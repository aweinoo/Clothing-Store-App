import 'dart:convert';
import 'package:clothstore/config/api_config.dart';
import 'package:clothstore/pages/homepage/model/newcollection.dart';
import 'package:http/http.dart' as http;

class NewCollectionRepository {
  Future<List<Newcollection>> getProducts() async {
    final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/products'));

    if (response.statusCode == 200) {
      final body = json.decode(response.body);
      final List products = body['products'];
      return products.map((e) => Newcollection.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
