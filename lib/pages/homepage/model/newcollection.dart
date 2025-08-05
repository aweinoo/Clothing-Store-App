class Newcollection {
  final String id;
  final String name;
  final String material;
  final String category;
  final int price;
  final String imageUrl;

  Newcollection({
    required this.id,
    required this.name,
    required this.material,
    required this.category,
    required this.price,
    required this.imageUrl,
  });

  factory Newcollection.fromJson(Map<String, dynamic> json) {
    return Newcollection(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      material: json['material'] ?? '',
      category: json['category'] ?? '',
      price: json['price'] ?? 0,
      imageUrl:
          json['images'] != null && json['images'].isNotEmpty
              ? json['images'][0]['url'] ?? ''
              : '',
    );
  }
}
