import 'package:clothstore/pages/cartpage/model/cartdata.dart';
import 'package:clothstore/pages/cartpage/repositories/cart_repository.dart';
import 'package:flutter/material.dart';

class CartDataModel extends ChangeNotifier {
  List<CartData> _cart = [];
  bool _isLoading = false;

  List<CartData> get cart => _cart;
  bool get isLoading => _isLoading;

  Future<void> fetchCart() async {
    _isLoading = true;
    notifyListeners();

    try {
      final repository = CartRepository();
      _cart = await repository.getCart();
    } catch (e) {
      print('Error fetching products: $e');
      _cart = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addToCart(CartData item) async {
    _isLoading = true;
    notifyListeners();

    try {
      final repository = CartRepository();
      await repository.addToCart(item); // Implement this in your repository
      await fetchCart();
    } catch (e) {
      print('Error adding to cart: $e');
    }

    _isLoading = false;
    notifyListeners();
  }
}
