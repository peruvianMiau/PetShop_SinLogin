import 'package:flutter/material.dart';
import 'package:petshop/core/service_locator.dart';
import 'package:petshop/core/utils/format_utils.dart';
import 'package:petshop/core/widgets/product_image.dart';
import 'package:petshop/features/cart/presentation/cart_view_model.dart';
import 'package:petshop/features/favorites/presentation/favorites_view_model.dart';
import 'package:petshop/features/products/domain/product.dart';
import 'package:petshop/features/products/presentation/product_detail_view_model.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  final ProductDetailViewModel viewModel;

  const ProductDetailPage({
    super.key,
    required this.product,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final FavoritesViewModel favorites = getIt<FavoritesViewModel>();
    final CartViewModel cart = getIt<CartViewModel>();
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool inStock = product.stock > 0;

    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: ListenableBuilder(
        listenable: Listenable.merge([viewModel, favorites]),
        builder: (context, child) {
          final bool isFavorite = favorites.isFavorite(product.id);
          return ListView(
            children: [
              ProductImage(
                url: product.imageUrl,
                width: double.infinity,
                height: 260,
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name, style: textTheme.headlineSmall),
                    const SizedBox(height: 8),
                    Text(
                      formatPrice(product.price),
                      style: textTheme.titleLarge?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Chip(
                      avatar: Icon(
                        inStock ? Icons.check_circle : Icons.cancel,
                        size: 18,
                      ),
                      label: Text(
                        inStock ? 'Stock: ${product.stock}' : 'Out of stock',
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(product.description, style: textTheme.bodyLarge),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton.filledTonal(
                          icon: const Icon(Icons.remove),
                          onPressed:
                              viewModel.quantity > 1 ? viewModel.decrement : null,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            '${viewModel.quantity}',
                            style: textTheme.headlineSmall,
                          ),
                        ),
                        IconButton.filledTonal(
                          icon: const Icon(Icons.add),
                          onPressed: viewModel.quantity < product.stock
                              ? () => viewModel.increment(product)
                              : null,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: Icon(isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border),
                            label: Text(
                                isFavorite ? 'Remove favorite' : 'Favorite'),
                            onPressed: () => favorites.toggleFavorite(product),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton.icon(
                            icon: const Icon(Icons.add_shopping_cart),
                            label: const Text('Add to cart'),
                            onPressed: inStock
                                ? () {
                                    cart.addItem(product, viewModel.quantity);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          '${viewModel.quantity} x ${product.name} added to cart',
                                        ),
                                      ),
                                    );
                                  }
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
