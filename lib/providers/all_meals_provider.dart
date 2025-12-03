import 'package:blinky_app/data/dummy_data.dart';
import 'package:blinky_app/models/meal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class MealsNotifier extends StateNotifier<List<Meal>> {
  MealsNotifier() : super(dummy_meals);

  void addToMeals(Meal meal) {
    state = [...state, meal];
  }
}

final MealsProvider = StateNotifierProvider<MealsNotifier, List<Meal>>((ref) {
  return MealsNotifier();
});
