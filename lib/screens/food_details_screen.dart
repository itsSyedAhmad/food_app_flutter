import 'package:flutter/material.dart';
import 'package:food_app/components/app_layout.dart';
import 'package:food_app/models/food.dart';

class FoodDetailsScreen extends StatefulWidget {
  const FoodDetailsScreen({super.key, required this.food});

  final Food food;

  @override
  State<FoodDetailsScreen> createState() => _FoodDetailsScreenState();
}

class _FoodDetailsScreenState extends State<FoodDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return AppLayout(
      header: _buildHeader(),
      content: Container(),
      headerHeight: 97,
    );
  }

  Widget _buildHeader() {
    return Container(
      alignment: Alignment.bottomLeft,
      padding: EdgeInsets.only(bottom: 32),

      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 24,
              height: 24,
              child: Image.asset("assets/images/back_arrow_red.png"),
            ),
          ),

          Text(widget.food.name),
        ],
      ),
    );
  }
}
