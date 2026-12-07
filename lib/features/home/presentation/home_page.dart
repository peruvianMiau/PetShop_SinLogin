import 'package:flutter/material.dart';
import 'package:petshop/features/cart/presentation/cart_tab.dart';
import 'package:petshop/features/cart/presentation/cart_view_model.dart';
import 'package:petshop/features/favorites/presentation/favorites_tab.dart';
import 'package:petshop/features/favorites/presentation/favorites_view_model.dart';
import 'package:petshop/features/products/presentation/products_tab.dart';
import 'package:petshop/features/products/presentation/products_view_model.dart';

class HomePage extends StatefulWidget {
  final ProductsViewModel productsViewModel;
  final FavoritesViewModel favoritesViewModel;
  final CartViewModel cartViewModel;

  const HomePage({
    super.key,
    required this.productsViewModel,
    required this.favoritesViewModel,
    required this.cartViewModel,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    widget.productsViewModel.loadProducts();
    widget.favoritesViewModel.loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('PetShop'),
          bottom: TabBar(
            tabs: [
              const Tab(icon: Icon(Icons.storefront), text: 'Products'),
              Tab(
                icon: ListenableBuilder(
                  listenable: widget.favoritesViewModel,
                  builder: (context, child) => Badge(
                    isLabelVisible: widget.favoritesViewModel.favorites.isNotEmpty,
                    label: Text('${widget.favoritesViewModel.favorites.length}'),
                    child: const Icon(Icons.favorite),
                  ),
                ),
                text: 'Favorites',
              ),
              Tab(
                icon: ListenableBuilder(
                  listenable: widget.cartViewModel,
                  builder: (context, child) => Badge(
                    isLabelVisible: widget.cartViewModel.items.isNotEmpty,
                    label: Text('${widget.cartViewModel.items.length}'),
                    child: const Icon(Icons.shopping_cart),
                  ),
                ),
                text: 'Cart',
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ProductsTab(viewModel: widget.productsViewModel),
            FavoritesTab(viewModel: widget.favoritesViewModel),
            CartTab(viewModel: widget.cartViewModel),
          ],
        ),
      ),
    );
  }
}
