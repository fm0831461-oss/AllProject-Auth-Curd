import 'package:flutter/material.dart';
import 'package:movie/E-commerce/Models/model_product.dart';
import 'package:movie/E-commerce/Services/product_services.dart';

class ProductProvide extends ChangeNotifier {
  product? pro;
  Future<void> get() async {
    pro = await ProductServices.get();
    notifyListeners();
  }
}
