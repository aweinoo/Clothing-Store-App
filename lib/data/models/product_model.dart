// import 'package:meta/meta.dart';
import 'dart:convert';

class Welcome {
  final Id id;
  final String name;
  final String description;
  final int price;
  final int discountPrice;
  final int countInStock;
  final String sku;
  final String category;
  final List<String> sizes;
  final List<String> colors;
  final String collections;
  final String material;
  final String gender;
  final List<Image> images;
  final bool isFeatured;
  final bool isPublished;
  final List<String> tags;
  final List<dynamic> metaKeywords;
  final Dimensions dimensions;
  final double weight;

  Welcome({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discountPrice,
    required this.countInStock,
    required this.sku,
    required this.category,
    required this.sizes,
    required this.colors,
    required this.collections,
    required this.material,
    required this.gender,
    required this.images,
    required this.isFeatured,
    required this.isPublished,
    required this.tags,
    required this.metaKeywords,
    required this.dimensions,
    required this.weight,
  });

  Welcome copyWith({
    Id? id,
    String? name,
    String? description,
    int? price,
    int? discountPrice,
    int? countInStock,
    String? sku,
    String? category,
    List<String>? sizes,
    List<String>? colors,
    String? collections,
    String? material,
    String? gender,
    List<Image>? images,
    bool? isFeatured,
    bool? isPublished,
    List<String>? tags,
    List<dynamic>? metaKeywords,
    Dimensions? dimensions,
    double? weight,
  }) => Welcome(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    price: price ?? this.price,
    discountPrice: discountPrice ?? this.discountPrice,
    countInStock: countInStock ?? this.countInStock,
    sku: sku ?? this.sku,
    category: category ?? this.category,
    sizes: sizes ?? this.sizes,
    colors: colors ?? this.colors,
    collections: collections ?? this.collections,
    material: material ?? this.material,
    gender: gender ?? this.gender,
    images: images ?? this.images,
    isFeatured: isFeatured ?? this.isFeatured,
    isPublished: isPublished ?? this.isPublished,
    tags: tags ?? this.tags,
    metaKeywords: metaKeywords ?? this.metaKeywords,
    dimensions: dimensions ?? this.dimensions,
    weight: weight ?? this.weight,
  );

  factory Welcome.fromRawJson(String str) => Welcome.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
    id: Id.fromJson(json["_id"]),
    name: json["name"],
    description: json["description"],
    price: json["price"],
    discountPrice: json["discountPrice"],
    countInStock: json["countInStock"],
    sku: json["sku"],
    category: json["category"],
    sizes: List<String>.from(json["sizes"].map((x) => x)),
    colors: List<String>.from(json["colors"].map((x) => x)),
    collections: json["collections"],
    material: json["material"],
    gender: json["gender"],
    images: List<Image>.from(json["images"].map((x) => Image.fromJson(x))),
    isFeatured: json["isFeatured"],
    isPublished: json["isPublished"],
    tags: List<String>.from(json["tags"].map((x) => x)),
    metaKeywords: List<dynamic>.from(json["metaKeywords"].map((x) => x)),
    dimensions: Dimensions.fromJson(json["dimensions"]),
    weight: json["weight"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "_id": id.toJson(),
    "name": name,
    "description": description,
    "price": price,
    "discountPrice": discountPrice,
    "countInStock": countInStock,
    "sku": sku,
    "category": category,
    "sizes": List<dynamic>.from(sizes.map((x) => x)),
    "colors": List<dynamic>.from(colors.map((x) => x)),
    "collections": collections,
    "material": material,
    "gender": gender,
    "images": List<dynamic>.from(images.map((x) => x.toJson())),
    "isFeatured": isFeatured,
    "isPublished": isPublished,
    "tags": List<dynamic>.from(tags.map((x) => x)),
    "metaKeywords": List<dynamic>.from(metaKeywords.map((x) => x)),
    "dimensions": dimensions.toJson(),
    "weight": weight,
  };
}

class Dimensions {
  final int length;
  final int width;
  final int height;

  Dimensions({required this.length, required this.width, required this.height});

  Dimensions copyWith({int? length, int? width, int? height}) => Dimensions(
    length: length ?? this.length,
    width: width ?? this.width,
    height: height ?? this.height,
  );

  factory Dimensions.fromRawJson(String str) =>
      Dimensions.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Dimensions.fromJson(Map<String, dynamic> json) => Dimensions(
    length: json["length"],
    width: json["width"],
    height: json["height"],
  );

  Map<String, dynamic> toJson() => {
    "length": length,
    "width": width,
    "height": height,
  };
}

class Id {
  final String oid;

  Id({required this.oid});

  Id copyWith({String? oid}) => Id(oid: oid ?? this.oid);

  factory Id.fromRawJson(String str) => Id.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Id.fromJson(Map<String, dynamic> json) => Id(oid: json["\u0024oid"]);

  Map<String, dynamic> toJson() => {"\u0024oid": oid};
}

class Image {
  final String url;
  final String altText;

  Image({required this.url, required this.altText});

  Image copyWith({String? url, String? altText}) =>
      Image(url: url ?? this.url, altText: altText ?? this.altText);

  factory Image.fromRawJson(String str) => Image.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Image.fromJson(Map<String, dynamic> json) =>
      Image(url: json["url"], altText: json["altText"]);

  Map<String, dynamic> toJson() => {"url": url, "altText": altText};
}
