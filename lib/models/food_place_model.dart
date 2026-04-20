import 'food_item_model.dart';

class FoodPlaceModel {
  final String id;
  final String name;
  final String description;
  final String image;
  final String location;
  final List<FoodItemModel> menu;

  const FoodPlaceModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.location,
    required this.menu,
  });
}
