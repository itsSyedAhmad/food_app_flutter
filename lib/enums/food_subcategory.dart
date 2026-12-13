import 'food_category.dart';

enum FoodSubcategory {
  bruschetta,
  springRolls,
  crepes,
  wings,
  skewers,
  salmon,
  mexican,
  bakedPotato,
  appetizer,
  sushi,
  pizza,
  chicken,
  curry,
  burger,
  cheese,
  freshPrawn,
  ceviche,
  padThai,
  beanBurger,
  lasagna,
  mushroom,
  risotto,
  broccoli,
  hummus,
  quinoa,
  salad,
  macarons,
  cupcakes,
  iceCream,
  flan,
  cheesecake,
  chocolateDessert,
  chocolateCake,
  brownie,
  coffee,
  cocktail,
  juice,
  milkshake,
  wine,
  pinaColada,
  mojito,
  craftBeer,
  iceTea,

  ;

  static FoodSubcategory? fromJson(String value) {
    for (final subcategory in values) {
      if (subcategory.label == value) return subcategory;
    }
    return null;
  }
}

extension FoodSubcategoryDetails on FoodSubcategory {
  String get label {
    return name
        .split(RegExp(r'(?=[A-Z])'))
        .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }

 
}
