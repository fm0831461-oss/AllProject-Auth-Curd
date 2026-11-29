import 'package:flutter/material.dart';
import 'package:movie/Library/Models/lib_model.dart';
import 'package:movie/Library/Services/lib_service.dart';

class LibProvider extends ChangeNotifier {
  Book? book;
  Future<void> get() async {
    book = await LibService.get();
    notifyListeners();
  }
}
