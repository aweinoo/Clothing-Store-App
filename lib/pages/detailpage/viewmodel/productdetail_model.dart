import 'package:clothstore/pages/detailpage/model/product_details.dart';
import 'package:clothstore/pages/detailpage/repositories/productdetail_repository.dart';
import 'package:flutter/widgets.dart';

class ProductdetailModel extends ChangeNotifier {
  List<ProductDetails> _details = [];
  bool _isLoading = false;

  List<ProductDetails> get details => _details;
  bool get isLoading => _isLoading;

  Future<void> fetchDetails(String productId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final repository = ProductDetailRepository(productId);
      _details = await repository.getProductDetails(productId);
    } catch (e) {
      print('Error fetching details: $e');
      _details = [];
    }

    _isLoading = false;
    notifyListeners();
  }
}
