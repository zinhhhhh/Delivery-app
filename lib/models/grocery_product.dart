class GroceryProduct {
  final String id;
  final String name;
  final double price;
  final String unit;
  final String country;
  final String imageUrl;
  final String description;
  final List<String> tags;

  const GroceryProduct({
    required this.id,
    required this.name,
    required this.price,
    required this.unit,
    required this.country,
    required this.imageUrl,
    required this.description,
    required this.tags,
  });
}