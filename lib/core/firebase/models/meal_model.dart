class MealModel {
  final String name;
  final String description;
  final String image;
  final String mealType;
  final double Price;

  MealModel({
    required this.name,
    required this.description,
    required this.image,
    required this.mealType,
    required this.Price,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "description": description,
      "imageUrl": image,
      "mealType": mealType,
      "Price": Price,
    };
  }

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      name: json["name"],
      description: json["description"],
      image: json["imageUrl"],
      mealType: json["mealType"],
      Price: json["Price"],
    );
  }
}
