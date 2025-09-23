import 'package:chat_app/core/di/repository_providers.dart';
import 'package:chat_app/core/helper/validation_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../repository/auth_repository.dart';

final signupViewModelProvider =
    ChangeNotifierProvider.autoDispose<SignupViewModel>((ref) {
      final repo = ref.read(authRepositoryProvider);
      return SignupViewModel(repo);
    });

class SignupViewModel extends ChangeNotifier {
  final Repository _repo;

  SignupViewModel(this._repo);

  String _email = '';
  String _name = '';
  String _nameError = '';
  String _error = '';
  String _password = '';
  String _emailError = '';
  String _passwordError = '';
  bool _isLoading = false;

  bool get isLoading => _isLoading;
  String get emailError => _emailError;
  String get nameError => _nameError;
  String get error => _error;
  String get passwordError => _passwordError;

  void updateName(String value) {
    _name = value;
    _nameError = Validation.validateName(value) ?? '';
    notifyListeners();
  }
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

  Future<bool> register() async {
    final emailError = Validation.validateEmail(_email);
    final nameError = Validation.validateName(_name);

    final passwordError = Validation.validatePassword(_password);

    if (emailError != null || passwordError != null || nameError != null) {
      _emailError = emailError ?? '';
      _passwordError = passwordError ?? '';
      _nameError = nameError ?? '';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    notifyListeners();
    _emailError = '';
    _passwordError = '';

    try {
      await _repo.registerUser(name: _name, email: _email, password: _password);
      _email = '';
      _name = '';
      _password = '';
      _error = '';

   
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {


      _error = e.message.toString();
      notifyListeners();
      return false;
    } catch (e) {
      _error = e.toString();
     
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners(); //
    }
  }

  void clearErrors() {
    _error = '';
    _nameError = '';
    _emailError = '';
    _passwordError = '';
    notifyListeners();
  }
}
