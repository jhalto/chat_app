
import 'package:chat_app/core/helper/validation_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../repository/auth_repository.dart';
import 'package:flutter/material.dart';

final loginViewModelProvider =
    ChangeNotifierProvider.autoDispose<LoginViewModel>((ref) {
      final repo = ref.read(authRepositoryProvider);
      return LoginViewModel(repo);
    });

class LoginViewModel extends ChangeNotifier {
  final Repository _repo;

  LoginViewModel(this._repo);

  String _email = '';
  String _error = '';
  String _password = '';
  String _emailError = '';
  String _passwordError = '';
  bool _isLoading = false;

  bool get isLoading => _isLoading;
  String get emailError => _emailError;
  String get error => _error;
  String get passwordError => _passwordError;

  void updateEmail(String value,) {
    _email = value;
    _emailError = Validation.validateEmail(value,) ?? '';
    notifyListeners();
  }


  void updatePassword(String value) {
    _password = value;
    _passwordError = Validation.validatePassword(value) ?? '';
    notifyListeners();
  }

  Future<bool> login() async {
    final emailError = Validation.validateEmail(_email);

    final passwordError = Validation.validatePassword(_password);

    if (emailError != null || passwordError != null) {
      _emailError = emailError??'';
      _passwordError = passwordError??'';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    notifyListeners();
    _emailError = '';
    _passwordError = '';

    try {
      await _repo.loginUser(_email, _password);
      _email = '';
      _password = '';
      _error = '';

      _isLoading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _isLoading = false;

      _error = e.message.toString();
      notifyListeners();
      return false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearErrors() {
    _error = '';
    _emailError = '';
    _passwordError = '';
    notifyListeners();
  }
}
