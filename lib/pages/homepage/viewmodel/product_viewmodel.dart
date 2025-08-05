import 'package:clothstore/data/models/product_model.dart';
import 'package:clothstore/repositories/product_repository.dart';
import 'package:flutter/material.dart';

class ProductViewmodel extends ChangeNotifier {
  final ProductRepository _repository = ProductRepository();

  List<Welcome> _products = [];
  bool _isLoading = false;

  List<Welcome> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _products = await _repository.getProducts();
    } catch (e) {
      print("Error fetching products: $e");
    }

    _isLoading = false;
    notifyListeners();
  }
}
