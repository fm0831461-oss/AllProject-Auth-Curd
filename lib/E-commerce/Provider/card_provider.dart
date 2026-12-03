import 'package:flutter/material.dart';
import 'package:movie/E-commerce/Models/card_model.dart';
import 'package:movie/E-commerce/Services/card_services.dart';

class CardProvider extends ChangeNotifier {
  Cart? cart;
  Future<void> get() async {
    cart = await CardServices.get();
    notifyListeners();
  }

  Future<void> add({required int productId, required int quantity}) async {
    await CardServices.add(productId: productId, quantity: quantity);
    // notifyListeners();
    await get();
  }

  Future<void> update({required int id, required int quantity}) async {
    await CardServices.update(id: id, quantity: quantity);
    // notifyListeners();
    await get();
  }

  Future<void> delete({required int id}) async {
    await CardServices.delete(id: id);
    // notifyListeners();
    await get();
  }
}
