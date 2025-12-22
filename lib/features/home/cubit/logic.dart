import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_10/core/firebase/firebase_db.dart';
import 'package:project_10/core/firebase/models/meal_model.dart';
import 'package:project_10/features/home/cubit/stata.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.firebaseDb}) : super(HomeInitial());
  FirebaseDB firebaseDb;
  List<MealModel> meals = [];
  List<MealModel> filterdMeals = [];

  //getALLMeals
  Future<void> getMeals() async {
    try {
      meals = await firebaseDb.getData();
      emit(HomeDataLaoded(meals));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  //getDataby category
  void getMealsByCategory(String mealType) {
    filterdMeals = meals.where((meal) {
      return meal.mealType == mealType;
    }).toList();
    emit(HomeDataLaoded(filterdMeals));
  }
}
