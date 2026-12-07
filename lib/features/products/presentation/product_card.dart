import 'package:flutter/material.dart';
import 'package:petshop/core/utils/format_utils.dart';
import 'package:petshop/core/widgets/product_image.dart';
import 'package:petshop/features/products/domain/product.dart';

class ProductCard extends StatelessWidget {
  final Product item;
  final VoidCallback onTap;
  final Widget? trailing;

  const ProductCard({
    super.key,
    required this.item,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),
        onTap: onTap,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: ProductImage(url: item.imageUrl, width: 64, height: 64),
        ),
        title: Text(item.name, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Text(formatPrice(item.price)),
        trailing: trailing ?? const Icon(Icons.chevron_right),
      ),
    );
  }
}
