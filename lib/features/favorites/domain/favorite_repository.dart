import 'package:petshop/features/products/domain/product.dart';

abstract class FavoriteRepository {
  Future<List<Product>> getFavorites();
  Future<void> addFavorite(Product product);
  Future<void> removeFavorite(String id);
}
