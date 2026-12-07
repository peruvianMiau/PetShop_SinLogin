import 'package:petshop/features/products/domain/product.dart';
import 'package:petshop/features/products/domain/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository _repository;

  const GetProductsUseCase({required ProductRepository repository})
      : _repository = repository;

  Future<List<Product>> execute() async {
    return await _repository.getProducts();
  }
}
