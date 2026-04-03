class Product {
  int? id;
  String title;
  double price;
  String description;
  bool favorite;

  Product({
    this.id,
    required this.title,
    required this.price,
    required this.description,
    this.favorite = false,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'],
        title: json['title'],
        price: json['price'].toDouble(),
        description: json['description'],
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'price': price,
        'description': description,
      };
}
