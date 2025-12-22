import 'package:project_10/core/firebase/models/meal_model.dart';

sealed class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeDataLaoded extends HomeState {
  final List<MealModel> meals;
  HomeDataLaoded(this.meals);
}

class HomeError extends HomeState {
  final String error;
  HomeError(this.error);
}
