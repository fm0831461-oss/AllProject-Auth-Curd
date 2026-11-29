import 'package:flutter/material.dart';
import 'package:movie/Library/Models/auth_models.dart';
import 'package:movie/Library/Services/auth_services.dart';

class AuthProvider extends ChangeNotifier {
  AuthModels? auth;
  bool isPass = true;
  Future<bool> login({required String email, required String password}) async {
    final response = await AuthServices.login(email: email, password: password);
    auth = response;
    return response.status;
  }

  Future<bool> sign({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    final response = await AuthServices.signUp(
      email: email,
      password: password,
      name: name,
      phone: phone,
    );
    auth = response;
    return response.status;
  }

  void toggle() {
    isPass = !isPass;
    notifyListeners();
  }
}
