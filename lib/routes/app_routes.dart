import 'package:flutter/material.dart';
import 'package:food_app/models/food.dart';
import 'package:food_app/screens/food_details_screen.dart';
import 'package:food_app/screens/login_screen.dart';
import 'package:food_app/screens/sign_up_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const login = '/login';
  static const signUp = '/sign-up';
  static const foodDetails = '/food-details';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => LoginScreen(
            isFromRoot: settings.arguments as bool? ?? false,
          ),
        );
      case signUp:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => SignUpScreen(
            isFromRoot: settings.arguments as bool? ?? false,
          ),
        );
      case foodDetails:
        final food = settings.arguments;
        if (food is! Food) {
          throw ArgumentError('The food details route requires a Food argument.');
        }
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => FoodDetailsScreen(food: food),
        );
      default:
        return null;
    }
  }
}
