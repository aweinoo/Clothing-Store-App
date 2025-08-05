import 'dart:convert';
import 'package:clothstore/config/api_config.dart';
import 'package:clothstore/pages/cartpage/model/cartdata.dart';
import 'package:http/http.dart' as http;

class CartRepository {
  Future<List<CartData>> getCart() async {
    final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/carts'));

    if (response.statusCode == 200) {
      final body = json.decode(response.body);
      final List cart = body['carts'];
      return cart.map((e) => CartData.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load cart products');
    }
  }

  Future<void> addToCart(CartData item) async {
    // Use your local DB logic to insert or update the item
    // For example, using sqflite or hive
  }
}
