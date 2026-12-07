import 'package:flutter/material.dart';
import 'package:petshop/core/service_locator.dart';
import 'package:petshop/features/products/presentation/product_card.dart';
import 'package:petshop/features/products/presentation/product_detail_page.dart';
import 'package:petshop/features/products/presentation/product_detail_view_model.dart';
import 'package:petshop/features/products/presentation/products_view_model.dart';

class ProductsTab extends StatelessWidget {
  final ProductsViewModel viewModel;

  const ProductsTab({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (viewModel.errorMessage != null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(viewModel.errorMessage!),
                const SizedBox(height: 12),
                FilledButton.tonal(
                  onPressed: viewModel.loadProducts,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        if (viewModel.products.isEmpty) {
          return const Center(child: Text('No products available'));
        }
        return RefreshIndicator(
          onRefresh: viewModel.loadProducts,
          child: ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: viewModel.products.length,
            itemBuilder: (context, index) {
              final item = viewModel.products[index];
              return ProductCard(
                item: item,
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
          ),
        );
      },
    );
  }
}
