import 'package:clothstore/pages/homepage/model/newcollection.dart';
import 'package:clothstore/pages/homepage/repositories/newcollection_repository.dart';
import 'package:flutter/material.dart';

class NewCollectionModel extends ChangeNotifier {
  List<Newcollection> _products = [];
  bool _isLoading = false;

  List<Newcollection> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      final repository = NewCollectionRepository();
      _products = await repository.getProducts();
    } catch (e) {
      print('Error fetching products: $e');
      _products = []; // Set to empty list on error
    }

    _isLoading = false;
    notifyListeners();
  }
}
