import 'package:dio/dio.dart';
import 'package:movie/Library/Models/auth_models.dart';

class AuthServices {
  static Dio dio = Dio();
  static Future<AuthModels> login({
    required String email,
    required String password,
  }) async {
    Response response = await dio.post(
      "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
      data: {"Email": email, "Password": password},
    );
    print(response.data);
    print(response.data.runtimeType);
    return AuthModels.fromJson(response.data);
  }

  static Future<AuthModels> signUp({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    final response = await dio.post(
      "https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
      data: {
        "Email": email,
        "Password": password,
        "Name": name,
        "Phone": phone,
      },
    );
    return AuthModels.fromJson(response.data);
  }
}
