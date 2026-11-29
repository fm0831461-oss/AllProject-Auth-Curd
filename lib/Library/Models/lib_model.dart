class LibModel {
  final int id;
  final String imageUrl;
  final double price;
  final String title;
  final String author;
  final String description;
  final double rate;

  LibModel({
    required this.id,
    required this.imageUrl,
    required this.price,
    required this.title,
    required this.author,
    required this.description,
    required this.rate,
  });
}

class Book {
  final List<LibModel> books;

  Book({required this.books});
  factory Book.fromJson(List<dynamic> json) {
    final tempList = json
        .map<LibModel>(
          (item) => LibModel(
            id: item["id"],
            imageUrl: item["imageUrl"] ?? "",
            price: item["price"],
            title: item["title"],
            author: item["author"],
            description: item["description"],
            rate: item["rate"],
          ),
        )
        .toList();
    return Book(books: tempList);
  }
}
