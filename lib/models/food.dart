import '../enums/food_category.dart';
import '../enums/food_subcategory.dart';

class Food {
  const Food({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.subcategory,
    required this.price,
    required this.currentDiscount,
  });

  final int id;
  final String name;
  final String description;
  final String imageUrl;
  final FoodCategory category;
  final FoodSubcategory subcategory;
  final double price;

  /// Current discount in percentage points (for example, `15` means 15%).
  final double currentDiscount;

  factory Food.fromJson(Map<String, dynamic> json) {
    final categoryValue = json['category'] as String;
    final category = FoodCategory.fromJson(categoryValue);
    if (category == null || category == FoodCategory.none) {
      throw FormatException('Unknown food category: $categoryValue');
    }

    final subcategoryValue = json['subcategory'] as String;
    final subcategory = FoodSubcategory.fromJson(subcategoryValue);
    if (subcategory == null) {
      throw FormatException('Unknown food subcategory: $subcategoryValue');
    }

    return Food(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      category: category,
      subcategory: subcategory,
      price: (json['price'] as num).toDouble(),
      currentDiscount: (json['currentDiscount'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'imageUrl': imageUrl,
    'category': category.label,
    'subcategory': subcategory.label,
    'price': price,
    'currentDiscount': currentDiscount,
  };

  @override
  String toString() =>
      'Food(id: $id, name: $name, description: $description, '
      'imageUrl: $imageUrl, category: ${category.label}, '
      'subcategory: ${subcategory.label}, price: $price, '
      'currentDiscount: $currentDiscount%)';
}
