import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/bloc/food_bloc.dart';
import 'package:food_app/components/food_card.dart';
import 'package:food_app/enums/food_category.dart';
import 'package:food_app/components/category_item_card.dart';
import 'package:food_app/components/app_layout.dart';
import 'package:food_app/models/food.dart';
import 'package:food_app/theme/app_colors.dart';

class MenuTabScreen extends StatefulWidget {
  const MenuTabScreen({super.key});

  @override
  State<MenuTabScreen> createState() => _MenuTabScreenState();
}

class _MenuTabScreenState extends State<MenuTabScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      header: Column(children: []),
      content: BlocBuilder<FoodBloc, FoodState>(
        builder: (context, foodState) {
          return Container(
            color: AppColors.orangeBase,
            child: Column(
              children: [
                // CategorySelector(),
                // Container(height: 200, width: double.infinity, color: Colors.green),
                Container(
                  height: 120,
                  width: double.infinity,
                  color: AppColors.orangeBase,
                  padding: EdgeInsets.only(
                    left: 35,
                    top: 15,
                    bottom: 0,
                    right: 35,
                  ),
                  child: LayoutBuilder(
                    builder: (context, k) {
                      final eachWidth =
                          k.maxWidth / FoodCategoryDetails.visible.length;
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: FoodCategoryDetails.visible.map((category) {
                          return ClipPath(
                            clipper: CurvedTabClipper(),

                            child: Container(
                              color: category == foodState.selectedCategory
                                  ? AppColors.whiteBase
                                  : AppColors.orangeBase,
                              width: eachWidth,
                              padding: EdgeInsets.only(
                                left: 9,
                                top: 11,
                                bottom: 0,
                                right: 9,
                              ),
                              child: CategoryItemCard(
                                category: category,
                                onTap: () {
                                  context.read<FoodBloc>().add(
                                    SetFoodCategory(selectedCategory: category),
                                  );
                                },
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                ),

                Expanded(
                  child: Container(
                    //width: double.infinity,
                    alignment: Alignment.topCenter,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 36),
                      child: _buildMenuViewContent(),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMenuViewContent() {
    return BlocBuilder<FoodBloc, FoodState>(
      builder: (context, state) {
        return ListView.builder(
          itemCount: state.foods.length,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            final food = state.foods[index];
            final imageUrl = "assets/images/${food.imageUrl}";
            //print(imageUrl);
            return Padding(
              padding: const EdgeInsets.only(top: 25),
              child: FoodCard(imageUrl: imageUrl, food: food),
            );
          },
        );
      },
    );
  }
}

class CurvedTabClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path();

    // Top corner radius (UNCHANGED)
    final radius = 30.0.clamp(0.0, w / 2);

    // Top-left
    path.moveTo(radius, 0);

    // Top edge
    //path.lineTo(w - radius, 0);

    // Top-right rounded corner (UNCHANGED)
    path.quadraticBezierTo(w, 0, w, radius);

    // Right vertical side
    path.lineTo(w, h * 1);

    // Right side moves inward
    // path.cubicTo(w, h * 0.65, w * 1.25, h * 0.65, w * 1.5, h * 1);

    // // Right bottom curve moves OUTWARD
    // path.cubicTo(w * 0.84, h * 0.90, w * 0.93, h, w, h);

    // Bottom edge
    path.lineTo(0, h);

    // Left bottom curve moves OUTWARD
    // path.cubicTo(w * 0.07, h, w * 0.16, h * 0.90, w * 0.16, h * 0.76);

    // // Left side moves outward to original edge
    // path.cubicTo(w * 0.16, h * 0.65, 0, h * 0.65, 0, h * 0.50);

    // Left vertical side
    path.lineTo(0, radius);

    // Top-left rounded corner (UNCHANGED)
    path.quadraticBezierTo(0, 0, radius, 0);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CurvedTabClipper oldClipper) {
    return false;
  }
}
