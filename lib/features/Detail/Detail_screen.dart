import 'package:flutter/material.dart';
import 'package:flutter_module_4/core/firebase/models/meal_model.dart';
import 'package:flutter_module_4/core/theme/app_text_styles.dart';
import 'package:flutter_module_4/core/theme/style_color.dart';
import 'package:flutter_module_4/features/ordar_doon/ordar_doon.dart';


class CoffeeDetailScreen extends StatefulWidget {
  final MealModel mealModel;

  const CoffeeDetailScreen({super.key, required this.mealModel});

  @override
  State<CoffeeDetailScreen> createState() => _CoffeeDetailScreenState();
}

class _CoffeeDetailScreenState extends State<CoffeeDetailScreen> {
  int selectedSize = 1; // 0 = S , 1 = M , 2 = L

  @override
  Widget build(BuildContext context) {
    final meal = widget.mealModel;
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      backgroundColor: AppColors.primaryLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          "Detail",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Icon(Icons.favorite_border, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(width * 0.075),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(width * 0.05),
              child: Image.network(
                meal.image,
                height: height * 0.25,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: height * 0.03),
            Text(
              meal.name,
              style: TextStyle(
                fontSize: width * 0.055,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: const [
                Spacer(),
                Decor(image: AssetImage("assets/Delivery.png")),
                Decor(image: AssetImage("assets/Coffe.png")),
                Decor(image: AssetImage("assets/milk.png")),
              ],
            ),
            Text(meal.mealType, style: const TextStyle(color: Colors.grey)),
            SizedBox(height: height * 0.015),
            Text(meal.description),
            SizedBox(height: height * 0.02),
            const Divider(),
            Text(
              "Description",
              style: TextStyle(
                fontSize: width * 0.045,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: height * 0.01),
            Text(
              meal.description,
              style: AppTextStyles.muted,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: height * 0.025),
            Text(
              "Size",
              style: TextStyle(
                fontSize: width * 0.045,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: height * 0.015),
            Row(
              children: [
                _sizeItem("S", 0, width),
                _sizeItem("M", 1, width),
                _sizeItem("L", 2, width),
              ],
            ),
            SizedBox(height: height * 0.03),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Price", style: AppTextStyles.muted),
                    Text(
                      "\$ ${meal.Price}",
                      style: TextStyle(
                        color: AppColors.buttoncolor,
                        fontSize: width * 0.055,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttoncolor,
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.22,
                      vertical: height * 0.027,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(width * 0.055),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const OrderDoneScreen(),
                      ),
                    );
                  },
                  child: const Text("Buy Now", style: AppTextStyles.button),
                ),
              ],
            ),
            SizedBox(height: height * 0.03),
          ],
        ),
      ),
    );
  }

  Widget _sizeItem(String text, int index, double width) {
    final isSelected = selectedSize == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedSize = index),
        child: Container(
          margin: EdgeInsets.only(right: width * 0.02),
          padding: EdgeInsets.symmetric(vertical: width * 0.035),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(width * 0.035),
            border: Border.all(
              color: isSelected ? AppColors.buttoncolor : Colors.grey.shade300,
            ),
            color: isSelected ? const Color(0xffFFF3EB) : Colors.white,
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: isSelected ? AppColors.buttoncolor : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Decor extends StatelessWidget {
  final ImageProvider image;
  const Decor({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      margin: EdgeInsets.only(left: width * 0.025),
      padding: EdgeInsets.all(width * 0.025),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(width * 0.03),
      ),
      child: Image(image: image, height: width * 0.05, width: width * 0.05),
    );
  }
}