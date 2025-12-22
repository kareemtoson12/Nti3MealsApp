// Karim Toson || kareemtoson1@gmail.com || Sun Dec 21 2025 19:27:43

class MealModel {
  final String name;
  final int calories;
  final String image;
  final String description;
  final String mealType;

  MealModel({
    required this.name,
    required this.calories,
    required this.image,
    required this.description,
    required this.mealType,
  });
  //to json
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'calories': calories,
      'image': image,
      'description': description,
      'mealType': mealType,
    };
  }
  //from json

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      name: json['name'],
      calories: json['calories'],
      image: json['image'],
      description: json['description'],
      mealType: json['mealType'],
    );
  }
}
