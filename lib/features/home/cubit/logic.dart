import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_module_4/core/firebase/firebase_db.dart';
import 'package:flutter_module_4/core/firebase/models/meal_model.dart';
import 'package:flutter_module_4/features/home/cubit/state.dart';

// class MaelCubit extends Cubit<MealState> {
//  MaelCubit({required this.firebaseDB}) : super(MealInitial());
//   final FirebaseDB firebaseDB;
//   List<MealModel>filteredMeals = [];
//   List<MealModel> meals = [];
//   Future<void> getMeal(String mealTyap) async {
//     emit(MealLoading());
//     try {
//        meals = await firebaseDB.getMeals();
//       emit(MealLoaded(meals: meals));
//     } catch (e) {
//       emit(MealError('Failed to fetch meals: $e'));
//     }
//   }
//   //filter meals 
//   void filterMeals(String category){
//     filteredMeals = meals.where((meal) => meal.mealType == category).toList();
  
//     emit(MealLoaded(meals: filteredMeals));
//   }


// }


class MaelCubit extends Cubit<MealState> {
  MaelCubit({required this.firebaseDB}) : super(MealInitial());

  final FirebaseDB firebaseDB;

  List<MealModel> _allMeals = [];

  Future<void> getMeal() async {
    emit(MealLoading());
    try {
      _allMeals = await firebaseDB.getMeals();
      emit(MealLoaded(meals: _allMeals));
    } catch (e) {
      emit(MealError('Failed to fetch meals: $e'));
    }
  }

  void filterMeals(String category) {
    final filteredMeals = _allMeals
        .where((meal) => meal.mealType == category)
        .toList();

    emit(MealLoaded(meals: filteredMeals));
  }

  void clearFilter() {
    emit(MealLoaded(meals: _allMeals));
  }
}
