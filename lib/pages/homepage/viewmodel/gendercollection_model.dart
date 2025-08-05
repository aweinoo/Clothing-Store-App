import 'package:clothstore/pages/homepage/model/gendercollection.dart';
import 'package:clothstore/pages/homepage/repositories/gendercollection_repository.dart';
import 'package:flutter/material.dart';

class GenderCollectionModel extends ChangeNotifier {
  List<GenderCollection> _gproducts = [];
  bool _isLoading = false;

  List<GenderCollection> get gproducts => _gproducts;
  bool get isLoading => _isLoading;

  Future<void> fetchGProducts([String gender = 'all']) async {
    _isLoading = true;
    notifyListeners();

    try {
      final repository = GenderCollectionRepository();
      final allProducts = await repository.getGProducts('all');
      if (gender == 'all') {
        // Custom mix: 1 women, 2 kids, 2 mens
        final women = allProducts.where((p) => p.gender == 'women').take(1);
        final kids = allProducts.where((p) => p.gender == 'kids').take(2);
        final men = allProducts.where((p) => p.gender == 'men').take(2);
        _gproducts = [...women, ...kids, ...men];
      } else {
        _gproducts = allProducts.where((p) => p.gender == gender).toList();
      }
    } catch (e) {
      print('Error fetching products: $e');
      _gproducts = []; // Set to empty list on error
    }

    _isLoading = false;
    notifyListeners();
  }
}
