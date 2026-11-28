import 'package:dio/dio.dart';
import 'package:movie/Movie/Models/movie_data.dart';

class MovieServices {
  static Dio dio = Dio();
  static Future<MovieData> get() async {
    try {
      Response response = await dio.get(
        "https://apimovie.runasp.net/api/Movies/",
      );
      print("GET MOVIES RESPONSE: ${response.data}");
      return MovieData.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }

  static Future<void> add({
    required int movieId,
    required int seatId,
    required String customerName,
  }) async {
    try {
      await dio.post(
        "https://apimovie.runasp.net/api/Bookings",
        data: {"id": movieId, "seatId": seatId, "customerName": customerName},
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }

  static Future<void> update({
    required int bookingId,
    required String customerName,
  }) async {
    try {
      await dio.put(
        "https://apimovie.runasp.net/api/Bookings/$bookingId",
        data: {"bookingId": bookingId, "customerName": customerName},
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }

  static Future<void> delete({required int bookingId}) async {
    try {
      await dio.delete(
        "https://apimovie.runasp.net/api/Bookings/$bookingId",
        data: {"bookingId": bookingId},
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }
}
