import 'package:diplomado_proyfinal/data/dto/login_dto.dart';
import 'package:diplomado_proyfinal/data/repositories/login_repository.dart';
import 'package:diplomado_proyfinal/data/requests/login_request.dart';
import 'package:diplomado_proyfinal/data/util/session_manager.dart';
import 'package:flutter/material.dart';

class LoginViewmodel extends ChangeNotifier {
  final LoginRepository repository;

  LoginViewmodel(this.repository);

  bool isLoading = false;
  String? errorMessage = "";
  LoginDto? _user;

  LoginDto? get user => _user;

  Future<void> requestLogin(LoginRequest request) async {
    try {
      isLoading = true;
      errorMessage = "";
      notifyListeners();

      _user = await repository.login(request);
      if (_user != null) await SessionManager.saveUser(_user!);

    } catch (e) {
      final message = e.toString();

      errorMessage = message;
    } finally {
      isLoading = false;

      notifyListeners();
    }
  }
}
