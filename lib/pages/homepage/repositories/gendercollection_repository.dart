import 'dart:convert';
import 'package:clothstore/config/api_config.dart';
import 'package:clothstore/pages/homepage/model/gendercollection.dart';
import 'package:http/http.dart' as http;

class GenderCollectionRepository {
  final String baseurl = ApiConfig.baseUrl;
  Future<List<GenderCollection>> getGProducts(String gender) async {
    final url =
        gender == 'all'
            ? '$baseurl/products'
            : '$baseurl/products?gender=$gender';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final body = json.decode(response.body);
      final List products = body['products'];
      return products.map((e) => GenderCollection.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
