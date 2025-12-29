import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_module_4/core/firebase/models/meal_model.dart';
import 'package:flutter_module_4/core/firebase/models/user_model.dart';

class FirebaseDB {
  //auth
  final FirebaseAuth auth = FirebaseAuth.instance;
  //firestore
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  //sign up
  Future<void> signUp(String email, String password, String name) async {
    UserCredential userCredential = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    UserModel userModel = UserModel(
      name: name,
      email: email,
      password: password,
      favoriteMeals: [],
    );
    try {
      await firestore
          .collection('Users')
          .doc(userCredential.user!.uid)
          .set(userModel.toJson());
      print('User registered successfully');
    } catch (e) {
      print('Error registering user: $e');
    }
  }

  //login
  Future<UserModel> login(String email, String password) async {
    UserCredential userCredential = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    try {
      DocumentSnapshot userDoc = await firestore
          .collection('Users')
          .doc(userCredential.user!.uid)
          .get();
      print('User logged in successfully');
      return UserModel.fromJson(userDoc.data() as Map<String, dynamic>);
    } catch (e) {
      print('Error logging in user: $e');
    }
    return UserModel(email: '', password: '', name: '', favoriteMeals: []);
  }

  Future<void> addDate() async {
    final List<MealModel> coffeeShopData = [
  // ☕ Hot Drinks
  MealModel(
    name: 'Cappuccino',
    Price: 5.50,
    image:
        'https://images.unsplash.com/photo-1534778101976-62847782c213',
    description: 'Rich espresso with steamed milk and foam',
    mealType: 'Hot Drinks',
  ),
  MealModel(
    name: 'Latte',
    Price: 4.40,
    image:
        'https://images.unsplash.com/photo-1570968915860-54d5c301fa9f',
    description: 'Smooth espresso with creamy steamed milk',
    mealType: 'Hot Drinks',
  ),
  MealModel(
    name: 'Americano',
    Price: 8.40,
    image:
        'https://images.unsplash.com/photo-1499961024600-ad094db305cc?q=80&w=1080&auto=format&fit=crop',
    description: 'Espresso diluted with hot water',
    mealType: 'Hot Drinks',
  ),

  // ❄️ Cold Drinks
  MealModel(
    name: 'Iced Coffee',
    Price: 7.40,
    image:
        'https://images.unsplash.com/photo-1517701604599-bb29b565090c',
    description: 'Chilled brewed coffee served over ice',
    mealType: 'Cold Drinks',
  ),
  MealModel(
    name: 'Iced Latte',
    Price: 6.40,
    image:
        'https://images.unsplash.com/photo-1572286258217-40142c1c6a70?q=80&w=1080&auto=format&fit=crop',
    description: 'Cold espresso with milk and ice',
    mealType: 'Cold Drinks',
  ),
  MealModel(
    name: 'Frappuccino',
    Price: 2.40,
    image:
        'https://images.unsplash.com/photo-1570968915860-54d5c301fa9f',
    description: 'Blended coffee with milk and ice',
    mealType: 'Cold Drinks',
  ),

  // 🍰 Desserts
  MealModel(
    name: 'Chocolate Muffin',
    Price: 4.20,
    image:
        'https://images.unsplash.com/photo-1571877227200-a0d98ea607e9?q=80&w=1080&auto=format&fit=crop',
    description: 'Soft chocolate muffin with rich cocoa flavor',
    mealType: 'Desserts',
  ),
  MealModel(
    name: 'Cheesecake',
    Price: 4.80,
    image:
        'https://images.unsplash.com/photo-1533134242443-d4fd215305ad?q=80&w=1080&auto=format&fit=crop',
    description: 'Classic creamy cheesecake',
    mealType: 'Desserts',
  ),
  
];
    for (var meal in coffeeShopData) {
      await firestore.collection('Meals').add(meal.toJson());
    }
  }

  Future<List<MealModel>> getMeals() async {
    List<MealModel> meals = [];
    QuerySnapshot snapshot = await firestore.collection('Meals').get();
    for (var doc in snapshot.docs) {
      meals.add(MealModel.fromJson(doc.data() as Map<String, dynamic>));
    }
    return meals;
  }
}
