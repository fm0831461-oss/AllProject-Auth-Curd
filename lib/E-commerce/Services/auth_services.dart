import 'package:dio/dio.dart';
import 'package:movie/E-commerce/Models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  static Dio dio = Dio();
  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"email": email, "password": password},
      );
      AuthModel model = AuthModel.fromJson(response.data);
      if (model.status) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", model.token!);
      }
      return model;
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }

  static Future<AuthModel> sign({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          "email": email,
          "password": password,
          "name": name,
          "phone": phone,
        },
      );
      AuthModel model = AuthModel.fromJson(response.data);
      return model;
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error${other.toString()}");
    }
  }
}
