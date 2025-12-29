import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_module_4/core/firebase/firebase_db.dart';
import 'package:flutter_module_4/core/firebase/models/meal_model.dart';
import 'package:flutter_module_4/features/home/cubit/state.dart';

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
    // الإضافة هنا: لو الكاتيجوري "All" اظهر كل البيانات اللي متسجلة في _allMeals
    if (category == 'All Coffee') {
      emit(MealLoaded(meals: _allMeals));
    } else {
      final filteredMeals = _allMeals
          .where((meal) => meal.mealType == category)
          .toList();
      emit(MealLoaded(meals: filteredMeals));
    }
  }

  // دي موجودة عندك وشغالة صح، تقدري تناديها لما تدوسي على "All"
  void clearFilter() {
    emit(MealLoaded(meals: _allMeals));
  }
  
  // دالة جديدة (اختياري) لو عايزة ترجعي كل البيانات من غير شروط
  void getAllMeals() {
    emit(MealLoaded(meals: _allMeals));
  }
}