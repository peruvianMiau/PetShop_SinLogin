import 'package:flutter/material.dart';
import 'package:petshop/features/products/domain/product.dart';

/// Holds the quantity selected on the detail screen.
class ProductDetailViewModel extends ChangeNotifier {
  int _quantity = 1;

  int get quantity => _quantity;

  void increment(Product product) {
    if (_quantity < product.stock) {
      _quantity++;
      notifyListeners();
    }
  }

  void decrement() {
    if (_quantity > 1) {
      _quantity--;
      notifyListeners();
    }
  }
}
