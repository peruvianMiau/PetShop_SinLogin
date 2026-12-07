import 'package:petshop/features/products/domain/product.dart';
import 'package:petshop/features/products/domain/product_repository.dart';
import 'package:petshop/features/products/infrastructure/remote/product_api.dart';
import 'package:petshop/features/products/infrastructure/remote/product_dto.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductApi _api;

  const ProductRepositoryImpl({required ProductApi api}) : _api = api;

  @override
  Future<List<Product>> getProducts() async {
    final List<ProductDto> dtos = await _api.getProducts();
    return dtos
        .map(
          (dto) => Product(
            id: dto.id,
            name: dto.name,
            price: dto.price,
            description: dto.description,
            imageUrl: dto.image,
            stock: dto.stock,
          ),
        )
        .toList();
  }
}
