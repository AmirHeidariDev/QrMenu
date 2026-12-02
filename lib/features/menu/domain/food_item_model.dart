class FoodItemModel {
  final String id, name, description, categoryId;
  final int price;
  final String? imageUrl;
  final bool isAvailable;
  final List<String?>? tags;

  const FoodItemModel({
    required this.id,
    required this.name,
    required this.description,
    required this.categoryId,
    required this.price,
    this.imageUrl,
    this.isAvailable = true,
    this.tags = const [],
  });
}
