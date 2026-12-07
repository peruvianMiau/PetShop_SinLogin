import 'package:petshop/core/constants/api_constants.dart';
import 'package:petshop/core/network/api_client.dart';
import 'package:petshop/features/products/infrastructure/remote/product_dto.dart';

class ProductApi {
  final ApiClient _client;

  const ProductApi({required ApiClient client}) : _client = client;

  Future<List<ProductDto>> getProducts() async {
    final json = await _client.get(ApiConstants.productsPath);
    // ignore: avoid_print
    print('PRODUCTS RESPONSE: $json');

    final List results = _extractList(json);
    return results
        .map((item) => ProductDto.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Finds the product list whether it comes directly or inside a key.
  List _extractList(dynamic json) {
    if (json is List) return json;
    if (json is Map) {
      for (final value in json.values) {
        if (value is List) return value;
        if (value is Map) {
          for (final inner in value.values) {
            if (inner is List) return inner;
          }
        }
      }
    }
    return [];
  }
}
