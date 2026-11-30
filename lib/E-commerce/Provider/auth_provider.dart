import 'package:flutter/material.dart';
import 'package:movie/E-commerce/Models/auth_model.dart';
import 'package:movie/E-commerce/Services/auth_services.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? model;
  Future<bool> login({required String email, required String password}) async {
    final res = await AuthServices.login(email: email, password: password);
    model = res;
    return res.status;
  }

  Future<bool> sign({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    final res = await AuthServices.sign(
      email: email,
      password: password,
      name: name,
      phone: phone,
    );
    model = res;
    return res.status;
  }
}
