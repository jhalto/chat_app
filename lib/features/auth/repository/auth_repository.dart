import 'package:chat_app/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authRepositoryProvider = Provider.autoDispose<Repository>((ref) {
  final service = ref.read(authServiceProvider);
 debugPrint("Repository created");
  return Repository(service);

});
class Repository {
  final AuthService _service;

  Repository(this._service);

  Future<void> registerUser({required String name, required String email,required String password}) {
    return _service.register( email: email,password: password,name: name);
  }
   Future<void> loginUser(String phone, String password) {
    return _service.login(phone, password);
  }
}