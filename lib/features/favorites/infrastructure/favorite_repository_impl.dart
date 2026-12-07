import 'package:petshop/features/favorites/domain/favorite_repository.dart';
import 'package:petshop/features/favorites/infrastructure/local/favorite_dao.dart';
import 'package:petshop/features/favorites/infrastructure/local/favorite_entity.dart';
import 'package:petshop/features/products/domain/product.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteDao _dao;

  const FavoriteRepositoryImpl({required FavoriteDao dao}) : _dao = dao;

  @override
  Future<List<Product>> getFavorites() async {
    final List<FavoriteEntity> entities = await _dao.getAllFavorites();
    return entities
        .map(
          (entity) => Product(
            id: entity.id,
            name: entity.name,
            price: entity.price,
            description: entity.description,
            imageUrl: entity.image,
            stock: entity.stock,
          ),
        )
        .toList();
  }

  @override
  Future<void> addFavorite(Product product) {
    return _dao.insertFavorite(
      FavoriteEntity(
        id: product.id,
        name: product.name,
        price: product.price,
        description: product.description,
        image: product.imageUrl,
        stock: product.stock,
      ),
    );
  }

  @override
  Future<void> removeFavorite(String id) => _dao.deleteFavorite(id);
}
