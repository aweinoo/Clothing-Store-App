class CartData {
  final String id;
  final String name;
  final String material;
  final String category;
  final int price;
  final String image;
  final String size;
  final String color;
  final int quantity;

  CartData({
    required this.id,
    required this.name,
    required this.material,
    required this.category,
    required this.price,
    required this.image,
    required this.size,
    required this.color,
    required this.quantity,
  });

  factory CartData.fromJson(Map<String, dynamic> json) {
    return CartData(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      material: json['material'] ?? '',
      category: json['category'] ?? '',
      price: json['price'] ?? 0,
      image: json['image'] ?? '',
      size: json['size'] ?? '',
      color: json['color'] ?? '',
      quantity: json['quantity'] ?? '',
    );
  }
}
