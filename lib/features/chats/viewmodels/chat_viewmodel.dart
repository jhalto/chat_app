import 'dart:async';
import 'package:chat_app/features/chats/models/message_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repository/chat_repository.dart';

final chatViewmodelProvider = NotifierProvider<ChatNotifier, ChatState>(
  ChatNotifier.new,
);

class ChatState {
  final String searchQuery;
  final String message;
  final List<Map<String, dynamic>> searchResults;
  final bool isLoading;
  final Map<String, dynamic> currentUserData;
  final String? errorMessage;

  const ChatState({
    this.searchQuery = "",
    this.message = "",
    this.searchResults = const [],
    this.currentUserData = const {},
    this.isLoading = false,
    this.errorMessage,
  });

  ChatState copyWith({
    String? searchQuery,
    String? message,
    List<Map<String, dynamic>>? searchResults,
    Map<String, dynamic>? currentUserData,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ChatState(
      searchQuery: searchQuery ?? this.searchQuery,
      message: message ?? this.message,
      searchResults: searchResults ?? this.searchResults,
      currentUserData: currentUserData ?? this.currentUserData,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class ChatNotifier extends Notifier<ChatState> {
  late final ChatRepository _repo;

  @override
  ChatState build() {
    _repo = ref.read(chatRepositoryProvider);
    loadCurrentUser();
    return const ChatState();
  }

  Future<void> loadCurrentUser() async {
    final userData = await _repo.getCurrentUser();
    if (userData.isNotEmpty) {
      state = state.copyWith(currentUserData: userData);
    }
  }

 Future<void> updateMessage(String value) async{
    state = state.copyWith(message: value);
  }
  
  Stream<List<Message>> getMessages(String otherUserId) {
    return _repo
        .getMessage(otherUserId: otherUserId)
        .map((snapshot) => snapshot.docs
            .map((doc) => Message.fromMap(doc.data() as Map<String, dynamic>))
            .toList());
  }

  Future<void> sendMessage({
    required String receiverId,
    required String receiverEmail,
    required String receiverName,
  }) async {

    if (state.message.isEmpty) {
      print("Current user data not loaded yet!");
      return;
    }
    _repo.sendMessage(
      senderName: state.currentUserData['name'],
      receiverId: receiverId,
      receiverEmail: receiverEmail,
      receiverName: receiverName,
      message: state.message,
    );
    state = state.copyWith(
      message: '',
    );
  }

  Future<void> updateSearchQuery(String query) async {
    state = state.copyWith(searchQuery: query);

    if (query.trim().isEmpty) {
      state = state.copyWith(searchResults: []);
      return;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final results = await _repo.searchUsers(query);
      state = state.copyWith(searchResults: results, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  void clearSearch() {
    state = state.copyWith(searchQuery: "", searchResults: []);
  }
}
