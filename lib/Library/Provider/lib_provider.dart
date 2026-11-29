import 'package:flutter/material.dart';
import 'package:movie/Library/Models/lib_model.dart';
import 'package:movie/Library/Services/lib_service.dart';

class LibProvider extends ChangeNotifier {
  Book? book;
  Future<void> get() async {
    book = await LibService.get();
    notifyListeners();
  }

  Future<void> search({required String title}) async {
    if (title.isEmpty) return;
    book = await LibService.search(title: title);
    notifyListeners();
  }
}
