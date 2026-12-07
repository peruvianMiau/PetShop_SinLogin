import 'package:flutter/material.dart';
import 'package:petshop/core/errors/api_exception.dart';
import 'package:petshop/features/favorites/application/add_favorite_use_case.dart';
import 'package:petshop/features/favorites/application/get_favorites_use_case.dart';
import 'package:petshop/features/favorites/application/remove_favorite_use_case.dart';
import 'package:petshop/features/products/domain/product.dart';

class FavoritesViewModel extends ChangeNotifier {
  final GetFavoritesUseCase _getFavorites;
  final AddFavoriteUseCase _addFavorite;
  final RemoveFavoriteUseCase _removeFavorite;

  List<Product> _favorites = [];
  String? _errorMessage;

  List<Product> get favorites => _favorites;
  String? get errorMessage => _errorMessage;

  FavoritesViewModel({
    required GetFavoritesUseCase getFavorites,
    required AddFavoriteUseCase addFavorite,
    required RemoveFavoriteUseCase removeFavorite,
  })  : _getFavorites = getFavorites,
        _addFavorite = addFavorite,
        _removeFavorite = removeFavorite;

  bool isFavorite(String id) => _favorites.any((item) => item.id == id);

  Future<void> loadFavorites() async {
    try {
      _favorites = await _getFavorites.execute();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = errorToMessage(e);
    } finally {
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(Product product) async {
    if (isFavorite(product.id)) {
      await removeFavorite(product.id);
    } else {
      await _addFavorite.execute(product);
      await loadFavorites();
    }
  }

  Future<void> removeFavorite(String id) async {
    await _removeFavorite.execute(id);
    await loadFavorites();
  }
}
