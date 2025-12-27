import 'package:flutter_module_4/core/firebase/models/meal_model.dart';

class MealState{}
class MealInitial extends MealState{}
class MealLoading extends MealState{}

class MealLoaded extends MealState{
  final List<MealModel> meals;
  MealLoaded({ required this.meals});
} 
class MealError extends MealState{
  final String error;
  MealError(this.error);
}