import 'package:petshop/features/favorites/domain/favorite_repository.dart';
import 'package:petshop/features/products/domain/product.dart';

class RemoveFavoriteUseCase {
  final FavoriteRepository _repository;

  const RemoveFavoriteUseCase({required FavoriteRepository repository})
      : _repository = repository;

  Future<void> execute(String id) => _repository.removeFavorite(id);
}
