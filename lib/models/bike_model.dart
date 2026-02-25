class BikeModel {
  final String id;
  final String name;
  final String brand;
  final String type;
  final double price;
  final String imageAsset;
  final String description;
  final Map<String, String> specifications;
  final bool isOnSale;
  final int salePercent;
  final bool isFeatured;

  const BikeModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.type,
    required this.price,
    required this.imageAsset,
    required this.description,
    required this.specifications,
    this.isOnSale = false,
    this.salePercent = 0,
    this.isFeatured = false,
  });

  double get salePrice => isOnSale ? price * (1 - salePercent / 100) : price;
}
