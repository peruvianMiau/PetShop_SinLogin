import 'package:petshop/features/favorites/domain/favorite_repository.dart';
import 'package:petshop/features/products/domain/product.dart';

class AddFavoriteUseCase {
  final FavoriteRepository _repository;

  const AddFavoriteUseCase({required FavoriteRepository repository})
      : _repository = repository;

  Future<void> execute(Product product) => _repository.addFavorite(product);
}
