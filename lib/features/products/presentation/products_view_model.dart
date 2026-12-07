import 'package:flutter/material.dart';
import 'package:petshop/core/errors/api_exception.dart';
import 'package:petshop/features/products/application/get_products_use_case.dart';
import 'package:petshop/features/products/domain/product.dart';

class ProductsViewModel extends ChangeNotifier {
  final GetProductsUseCase _getProducts;

  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  ProductsViewModel({required GetProductsUseCase getProducts})
      : _getProducts = getProducts;

  Future<void> loadProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _getProducts.execute();
    } catch (e) {
      _errorMessage = errorToMessage(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
