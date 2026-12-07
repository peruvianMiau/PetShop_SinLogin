class ProductDto {
  final String id;
  final String name;
  final double price;
  final String description;
  final String image;
  final int stock;

  const ProductDto({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.image,
    required this.stock,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      price: double.tryParse('${json['price']}') ?? 0,
      description: (json['description'] ?? '').toString(),
      image: (json['image'] ?? json['imageUrl'] ?? json['image_url'] ?? '')
          .toString(),
      stock: int.tryParse('${json['stock']}') ?? 0,
    );
  }
}
