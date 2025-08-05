class ProductDetails {
  final String id;
  final String name;
  final String description;
  final List<String> color;
  final int price;
  final String material;
  final String category;
  final List<String> image;
  final List<String> sizes;
  final String code;

  ProductDetails({
    required this.id,
    required this.name,
    required this.description,
    required this.color,
    required this.material,
    required this.category,
    required this.price,
    required this.image,
    required this.sizes,
    required this.code,
  });

  factory ProductDetails.fromJson(Map<String, dynamic> json) {
    return ProductDetails(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      material: json['material'] ?? '',
      category: json['category'] ?? '',
      price: json['price'] ?? 0,
      color:
          (json['colors'] as List<dynamic>?)
              ?.map((color) => color.toString())
              .toList() ??
          [],
      image:
          (json['images'] as List<dynamic>?)
              ?.map((img) => img['url'].toString())
              .toList() ??
          [],
      sizes:
          (json['sizes'] as List<dynamic>?)
              ?.map((size) => size.toString())
              .toList() ??
          [],
      code: json['sku'] ?? '',
    );
  }
}
