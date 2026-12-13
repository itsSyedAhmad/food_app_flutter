import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/enums/food_category.dart';
import 'package:food_app/models/food.dart';
import 'package:food_app/repository/food_repo.dart';

sealed class FoodEvent;

final class GetFoods extends FoodEvent {}

final class SetFoodCategory extends FoodEvent {
  final FoodCategory selectedCategory;

  SetFoodCategory({required this.selectedCategory});
}

final class FoodState {
  final List<Food> foods;
  final FoodCategory selectedCategory;

  const FoodState({
    required this.foods,
    this.selectedCategory = FoodCategory.none,
  });

  FoodState copyWith({List<Food>? foods, FoodCategory? selectedCategory}) {
    return FoodState(
      foods: foods ?? this.foods,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class FoodBloc extends Bloc<FoodEvent, FoodState> {
  final FoodRepo _foodRepo;

  FoodBloc({FoodRepo? foodRepo})
    : _foodRepo = foodRepo ?? FoodRepo(),
      super(const FoodState(foods: [])) {
    on<GetFoods>(_onGetFoods);

    on<SetFoodCategory>(_onSetFoodCategory);
  }
  void _onGetFoods(GetFoods event, Emitter<FoodState> emit) async {
    print("....................>>>");
    try {
      final foodList = await _foodRepo.getFoods();
      emit(state.copyWith(foods: foodList));
    } catch (e) {
      print("failed to get foods");
    }
  }

  void _onSetFoodCategory(SetFoodCategory event, Emitter<FoodState> emit) {
    emit(state.copyWith(selectedCategory: event.selectedCategory));
  }
}
