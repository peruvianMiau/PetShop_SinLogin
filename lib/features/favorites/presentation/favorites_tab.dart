import 'package:flutter/material.dart';
import 'package:petshop/core/service_locator.dart';
import 'package:petshop/features/favorites/presentation/favorites_view_model.dart';
import 'package:petshop/features/products/presentation/product_card.dart';
import 'package:petshop/features/products/presentation/product_detail_page.dart';
import 'package:petshop/features/products/presentation/product_detail_view_model.dart';

class FavoritesTab extends StatelessWidget {
  final FavoritesViewModel viewModel;

  const FavoritesTab({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.errorMessage != null) {
          return Center(child: Text(viewModel.errorMessage!));
        }
        if (viewModel.favorites.isEmpty) {
          return const Center(child: Text('You have no favorites yet'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: viewModel.favorites.length,
          itemBuilder: (context, index) {
            final item = viewModel.favorites[index];
            return ProductCard(
              item: item,
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Remove from favorites',
                onPressed: () => viewModel.removeFavorite(item.id),
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ProductDetailPage(
                    product: item,
                    viewModel: getIt<ProductDetailViewModel>(),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
