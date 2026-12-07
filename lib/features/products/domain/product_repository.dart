import 'package:petshop/features/products/domain/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
}
