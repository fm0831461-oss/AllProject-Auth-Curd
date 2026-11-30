import 'package:dio/dio.dart';
import 'package:movie/E-commerce/Models/model_product.dart';

class ProductServices {
  static Dio dio = Dio();

  static Future<product> get() async {
    try {
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/Products",
      );
      return product.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error${other.toString()}");
    }
  }
}
