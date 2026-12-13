import 'package:flutter/material.dart';
import 'package:food_app/models/food.dart';
import 'package:food_app/routes/app_routes.dart';
import 'package:food_app/theme/app_colors.dart';

class FoodCard extends StatelessWidget {
  const new({super.key, required this.imageUrl, required this.food});

  final String imageUrl;
  final Food food;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context, rootNavigator: true).pushNamed(
        AppRoutes.foodDetails,
        arguments: food,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(36),
            child: SizedBox(
              height: 174,
              width: double.infinity,
              child: Image.asset(
                imageUrl,
                width: double.infinity,
                height: 174,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(height: 4),
          Text(
            food.name,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: AppColors.font,
            ),
          ),
          Text(
            food.description,
            style: TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 12,
              color: AppColors.font,
            ),
          ),
          Container(height: 25),
          Container(height: 1, color: AppColors.orangeBase),
        ],
      ),
    );
  }
}
