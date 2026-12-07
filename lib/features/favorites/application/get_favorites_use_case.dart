import 'package:petshop/features/favorites/domain/favorite_repository.dart';
import 'package:petshop/features/products/domain/product.dart';

class GetFavoritesUseCase {
  final FavoriteRepository _repository;

  const GetFavoritesUseCase({required FavoriteRepository repository})
      : _repository = repository;

  Future<List<Product>> execute() => _repository.getFavorites();
}
