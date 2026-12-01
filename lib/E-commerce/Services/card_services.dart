import 'package:dio/dio.dart';
import 'package:movie/E-commerce/Models/card_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CardServices {
  static Dio dio = Dio();
  static Future<Cart> get() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart/",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      print("STATUS: ${response.statusCode}");
      print("RESPONSE: ${response.data}");
      return Cart.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }

  static Future<void> add({
    required int productId,
    required int quantity,
  }) async {
    try {
      SharedPreferences shard = await SharedPreferences.getInstance();
      String? token = shard.getString("token");

      await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart/",
        data: {"productId": productId, "quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }

  static Future<void> update({required int id, required int quantity}) async {
    try {
      SharedPreferences shard = await SharedPreferences.getInstance();
      String? token = shard.getString("token");
      await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart/$id",
        data: {"quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }

  static Future<void> delete({required int id}) async {
    try {
      SharedPreferences shard = await SharedPreferences.getInstance();
      String? token = shard.getString("token");
      await dio.delete(
        "https://e-shoppingapi.runasp.net/api/Cart/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error${other.toString()}");
    }
  }
}
