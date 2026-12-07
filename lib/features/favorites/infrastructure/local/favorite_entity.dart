class FavoriteEntity {
  final String id;
  final String name;
  final double price;
  final String description;
  final String image;
  final int stock;

  const FavoriteEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.image,
    required this.stock,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'description': description,
      'image': image,
      'stock': stock,
    };
  }

  factory FavoriteEntity.fromMap(Map<String, dynamic> map) {
    return FavoriteEntity(
      id: map['id'] as String,
      name: map['name'] as String,
      price: (map['price'] as num).toDouble(),
      description: map['description'] as String,
      image: map['image'] as String,
      stock: map['stock'] as int,
    );
  }
}
