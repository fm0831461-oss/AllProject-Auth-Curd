import 'package:flutter/material.dart';
import 'package:movie/Movie/Models/movie_data.dart';
import 'package:movie/Movie/Services/movie_services.dart';

class MovieProviders extends ChangeNotifier {
  MovieData? data;
  Future<void> get() async {
    data = await MovieServices.get();
    notifyListeners();
  }

  Future<void> add({
    required int movieId,
    required int seatId,
    required String customerName,
  }) async {
    await MovieServices.add(
      movieId: movieId,
      seatId: seatId,
      customerName: customerName,
    );
    notifyListeners();
  }

  Future<void> update({
    required int bookingId,
    required String customerName,
  }) async {
    await MovieServices.update(
      bookingId: bookingId,
      customerName: customerName,
    );
    notifyListeners();
  }

  Future<void> delete({required int bookingId}) async {
    await MovieServices.delete(bookingId: bookingId);
    notifyListeners();
  }
}
