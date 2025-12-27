import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_module_4/core/theme/style_color.dart';
import 'package:flutter_module_4/core/theme/app_text_styles.dart';
import 'package:flutter_module_4/features/favourite/favourite_screen.dart';
import 'package:flutter_module_4/features/home/cubit/logic.dart';
import 'package:flutter_module_4/features/home/cubit/state.dart';
import 'package:flutter_module_4/features/home/widgets/custome_category_button.dart';
import 'package:flutter_module_4/features/home/widgets/custome_food_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = const ['Breakfast', 'Lunch', 'Dinner'];

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<MaelCubit>().getMeal();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Row(
              children: const [
                Icon(
                  Icons.wb_sunny_outlined,
                  size: 35,
                  color: AppColors.accent,
                ),
                Text(
                  " Good Morning",
                  style: TextStyle(
                    color: AppColors.bodyText,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                Icon(Icons.shopping_cart),
              ],
            ),

            const SizedBox(height: 15),
            Row(
              children: [
                const Text("Category", style: AppTextStyles.sectionTitle),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => FavouriteScreen()),
                    );
                  },
                  child: const Text(
                    "See All",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return CustomeCategoryButton(
                    text: categories[index],
                    isSelected: selectedIndex == index,
                    onTap: () {
                      setState(() => selectedIndex = index);
                      context.read<MaelCubit>().filterMeals(categories[index]);
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            /// Meals
            Expanded(
              child: BlocBuilder<MaelCubit, MealState>(
                builder: (context, state) {
                  if (state is MealLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is MealError) {
                    return Center(child: Text(state.error));
                  }

                  if (state is MealLoaded) {
                    return GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 3 / 4,
                          ),
                      itemCount: state.meals.length,
                      itemBuilder: (context, index) {
                        final meal = state.meals[index];
                        return CustomeFoodCard(
                          imageUrl: meal.image,
                          title: meal.name,
                          kcal: meal.calories,
                          time: '5',
                        );
                      },
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
