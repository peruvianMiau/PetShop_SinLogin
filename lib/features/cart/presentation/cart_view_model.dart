import 'package:flutter/material.dart';
import 'package:petshop/features/cart/domain/cart_item.dart';
import 'package:petshop/features/products/domain/product.dart';

class CartViewModel extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();
  double get total => _items.values.fold(0, (sum, item) => sum + item.subtotal);

  int _maxQuantity(Product product) => product.stock > 0 ? product.stock : 1;

  void addItem(Product product, int quantity) {
    final int current = _items[product.id]?.quantity ?? 0;
    final int newQuantity =
        (current + quantity).clamp(1, _maxQuantity(product)).toInt();
    _items[product.id] = CartItem(product: product, quantity: newQuantity);
    notifyListeners();
  }

  void increment(String id) {
    final CartItem? item = _items[id];
    if (item == null || item.quantity >= _maxQuantity(item.product)) return;
    _items[id] = item.copyWith(quantity: item.quantity + 1);
    notifyListeners();
  }

  void decrement(String id) {
    final CartItem? item = _items[id];
    if (item == null) return;
    if (item.quantity > 1) {
      _items[id] = item.copyWith(quantity: item.quantity - 1);
    } else {
      _items.remove(id);
    }
    notifyListeners();
  }
}
