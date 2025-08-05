import 'dart:convert';
import 'package:clothstore/config/api_config.dart';
import 'package:clothstore/pages/detailpage/model/product_details.dart';
import 'package:http/http.dart' as http;

class ProductDetailRepository {
  ProductDetailRepository(String id);

  Future<List<ProductDetails>> getProductDetails(String productId) async {
    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/products/$productId'),
    );

    if (response.statusCode == 200) {
      final body = json.decode(response.body);
      // Try both common API response structures:
      if (body is Map && body.containsKey('product')) {
        // If API returns { "product": { ... } }
        return [ProductDetails.fromJson(body['product'])];
      } else if (body is Map && body.containsKey('_id')) {
        // If API returns just the product object
        return [ProductDetails.fromJson(body as Map<String, dynamic>)];
      } else {
        throw Exception('Unexpected API response format');
      }
    } else {
      throw Exception('Failed to load product');
    }
  }
}
