import 'dart:convert';
import 'package:clothstore/config/api_config.dart';
import 'package:clothstore/data/models/product_model.dart';
import 'package:clothstore/pages/homepage/model/gendercollection.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  final String baseurl = ApiConfig.baseUrl;

  Future<List<Welcome>> fetchProducts() async {
    final response = await http.get(Uri.parse('$baseurl/products'));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List<dynamic> productsJson = jsonData['products'];
      return productsJson.map((e) => Welcome.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<void> fetchGenderProducts(String gender) async {
    final url =
        gender == 'all'
            ? '$baseurl/products'
            : '$baseurl/products?gender=$gender';
    final gresponse = await http.get(Uri.parse(url));

    if (gresponse.statusCode == 200) {
      final jsonData = json.decode(gresponse.body);
      final List<dynamic> gproductsJson = jsonData['products'];
      gproductsJson.map((e) => GenderCollection.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
