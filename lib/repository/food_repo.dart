import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:food_app/models/food.dart';

final class FoodRepo {
  Future<List<Food>?> getFoods() async {
    print("_getFoods called");
    try {
      final jsonString = await rootBundle.loadString('assets/data/foods.json');
      final List<dynamic> jsonList = jsonDecode(jsonString) as List<dynamic>;
      print("_getFoods decode successful");
      final foodList = jsonList.map((e) {
        return Food.fromJson(e as Map<String, dynamic>);
      }).toList();
      foodList.forEach((f) => print(f.toString()));

      return foodList;
    } on Exception catch (error) {
      print('Failed to load foods: $error');
      rethrow;
    }
  }
}
