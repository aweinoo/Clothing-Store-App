class GenderCollection {
  final String id;
  final String name;
  final String material;
  final String category;
  final int price;
  final String imageUrl;
  final String gender;
  final List<String> colors;

  GenderCollection({
    required this.id,
    required this.name,
    required this.material,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.gender,
    required this.colors,
  });

  factory GenderCollection.fromJson(Map<String, dynamic> json) {
    return GenderCollection(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      material: json['material'] ?? '',
      category: json['category'] ?? '',
      price: json['price'] ?? 0,
      imageUrl:
          json['images'] != null && json['images'].isNotEmpty
              ? json['images'][0]['url'] ?? ''
              : '',
      gender: json['gender'] ?? '',
      colors:
          (json['colors'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }
}
