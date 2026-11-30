class ModelProduct {
  final int id;
  final String name;
  final num price;
  final String image;
  final String description;

  ModelProduct({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
  });
}

class product {
  List<ModelProduct> products;

  product({required this.products});
  factory product.fromJson(Map<String, dynamic> json) {
    final tempList = json["data"]
        .map<ModelProduct>(
          (item) => ModelProduct(
            id: item["id"],
            name: item["name"],
            price: item["price"],
            image: item["image"],
            description: item["description"],
          ),
        )
        .toList();
    return product(products: tempList);
  }
}
