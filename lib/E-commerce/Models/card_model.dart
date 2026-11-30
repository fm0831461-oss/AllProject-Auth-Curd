import 'dart:io';

class CardModel {
  final int id;
  final int productId;
  final String productName;
  final String image;
  final String description;
  final num price;
  final int quantity;

  CardModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.image,
    required this.description,
    required this.price,
    required this.quantity,
  });
}

class Cart {
  final List<CardModel> carts;

  Cart({required this.carts});
  factory Cart.fromJson(Map<String, dynamic> json) {
    final tempList = json["data"]
        .map<CardModel>(
          (cart) => CardModel(
            id: cart["id"],
            productId: cart["productId"],
            productName: cart["productName"],
            image: cart["image"],
            description: cart["description"],
            price: cart["price"],
            quantity: cart["quantity"],
          ),
        )
        .toList();
    return Cart(carts: tempList);
  }
}
