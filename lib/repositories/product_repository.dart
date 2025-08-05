import 'package:clothstore/data/models/product_model.dart';
import 'package:clothstore/services/api_services.dart';

class ProductRepository {
  final ApiServices _apiService = ApiServices();

  Future<List<Welcome>> getProducts() {
    return _apiService.fetchProducts();
  }
}
