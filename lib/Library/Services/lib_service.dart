import 'package:dio/dio.dart';
import 'package:movie/Library/Models/lib_model.dart';

class LibService {
  static Dio dio = Dio();
  static Future<Book> get() async {
    try {
      Response response = await dio.get(
        " https://librarysystemflutterteam.runasp.net/api/Book/GetBooks/",
      );
      return Book.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error${other.toString()}");
    }
  }

  static Future<Book> search({required String title}) async {
    try {
      Response response = await dio.get(
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$title",
      );
      return Book.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error${other.toString()}");
    }
  }
}
