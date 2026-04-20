import 'package:gem_museum_app/models/food_item_model.dart';
import 'package:gem_museum_app/models/food_place_model.dart';

class FoodData {
  static const List<FoodPlaceModel> places = [
    FoodPlaceModel(
      id: "pharaohs_feast",
      name: "Pharaohs Feast",
      description:
          "Fine dining inspired by the rich culinary heritage of ancient Egypt.",
      image: "assets/images/food/pharaohs_feast.jpg",
      location: "Grand Egyptian Museum",
      menu: [
        FoodItemModel(
          id: "smash_burger",
          name: "Smash Burger",
          image: "assets/images/food/smash_burger.jpg",
          price: 145,
          description: "Juicy smashed beef burger with melted cheese.",
        ),

        FoodItemModel(
          id: "classic_beef",
          name: "Classic Beef Burger",
          image: "assets/images/food/classic_burger.jpg",
          price: 110,
          description: "Grilled beef burger with lettuce and tomato.",
        ),

        FoodItemModel(
          id: "spicy_burger",
          name: "Spicy Jalapeño Burger",
          image: "assets/images/food/spicy_burger.jpg",
          price: 120,
          description: "Beef burger with spicy sauce and jalapeños.",
        ),

        FoodItemModel(
          id: "grilled_steak",
          name: "Grilled Steak",
          image: "assets/images/food/steak.jpg",
          price: 220,
          description: "Tender grilled steak served with herbs and sauce.",
        ),

        FoodItemModel(
          id: "chicken_wrap",
          name: "Chicken Wrap",
          image: "assets/images/food/chicken_wrap.jpg",
          price: 95,
          description: "Grilled chicken wrap with fresh vegetables.",
        ),

        FoodItemModel(
          id: "fries",
          name: "Crispy French Fries",
          image: "assets/images/food/fries.jpg",
          price: 45,
          description: "Golden crispy fries served with ketchup.",
        ),

        FoodItemModel(
          id: "pizza",
          name: "Margherita Pizza",
          image: "assets/images/food/pizza.jpg",
          price: 130,
          description: "Classic Italian pizza with tomato and mozzarella.",
        ),

        FoodItemModel(
          id: "lava_cake",
          name: "Chocolate Lava Cake",
          image: "assets/images/food/lava_cake.jpg",
          price: 90,
          description: "Warm chocolate cake with a molten center.",
        ),
      ],
    ),

    // ===================================================================
    FoodPlaceModel(
      id: "nile_cafe",
      name: "Nile Terrace Café",
      description:
          "Relax with coffee and desserts while enjoying the museum atmosphere.",
      image: "assets/images/food/nile_cafe.jpg",
      location: "Museum Terrace",
      menu: [
        FoodItemModel(
          id: "latte",
          name: "Café Latte",
          image: "assets/images/food/latte.jpg",
          price: 60,
          description: "Fresh espresso with steamed milk.",
        ),

        FoodItemModel(
          id: "cappuccino",
          name: "Cappuccino",
          image: "assets/images/food/cappuccino.jpg",
          price: 65,
          description: "Espresso with steamed milk foam.",
        ),

        FoodItemModel(
          id: "iced_coffee",
          name: "Iced Coffee",
          image: "assets/images/food/iced_coffee.jpg",
          price: 70,
          description: "Cold refreshing iced coffee with milk.",
        ),

        FoodItemModel(
          id: "croissant",
          name: "Butter Croissant",
          image: "assets/images/food/croissant.jpg",
          price: 50,
          description: "Classic French croissant baked fresh daily.",
        ),

        FoodItemModel(
          id: "pancakes",
          name: "Pancakes",
          image: "assets/images/food/pancakes.jpg",
          price: 75,
          description: "Fluffy pancakes served with maple syrup.",
        ),

        FoodItemModel(
          id: "cheesecake",
          name: "Cheesecake",
          image: "assets/images/food/cheesecake.jpg",
          price: 80,
          description: "Creamy cheesecake with biscuit base.",
        ),

        FoodItemModel(
          id: "muffin",
          name: "Chocolate Muffin",
          image: "assets/images/food/muffin.jpg",
          price: 55,
          description: "Soft chocolate muffin with chocolate chips.",
        ),

        FoodItemModel(
          id: "tiramisu",
          name: "Tiramisu",
          image: "assets/images/food/tiramisu.jpg",
          price: 90,
          description: "Classic Italian coffee-flavored dessert.",
        ),
      ],
    ),

    // ===================================================================
    FoodPlaceModel(
      id: "kids_meals",
      name: "Kids Kingdom Meals",
      description:
          "Family friendly meals designed specially for kids visiting the museum.",
      image: "assets/images/food/kids_meals.jpg",
      location: "Family Area",
      menu: [
        FoodItemModel(
          id: "kids_burger",
          name: "Kids Mini Burger",
          image: "assets/images/food/kids_burger.jpg",
          price: 75,
          description: "Mini burger specially made for kids.",
        ),

        FoodItemModel(
          id: "kids_fries",
          name: "Kids Fries",
          image: "assets/images/food/kids_fries.jpg",
          price: 40,
          description: "Crispy golden fries loved by kids.",
        ),

        FoodItemModel(
          id: "kids_pizza",
          name: "Kids Cheese Pizza",
          image: "assets/images/food/kids_pizza.jpg",
          price: 85,
          description: "Small cheesy pizza perfect for children.",
        ),

        FoodItemModel(
          id: "hotdog",
          name: "Hot Dog",
          image: "assets/images/food/hotdog.jpg",
          price: 70,
          description: "Classic hot dog with ketchup and mustard.",
        ),

        FoodItemModel(
          id: "nuggets",
          name: "Chicken Nuggets",
          image: "assets/images/food/nuggets.jpg",
          price: 80,
          description: "Crispy chicken nuggets with dipping sauce.",
        ),

        FoodItemModel(
          id: "juice",
          name: "Fresh Juice",
          image: "assets/images/food/juice.jpg",
          price: 45,
          description: "Refreshing fresh fruit juice.",
        ),

        FoodItemModel(
          id: "icecream",
          name: "Ice Cream",
          image: "assets/images/food/icecream.jpg",
          price: 50,
          description: "Sweet ice cream dessert loved by kids.",
        ),

        FoodItemModel(
          id: "donut",
          name: "Donut",
          image: "assets/images/food/donut.jpg",
          price: 45,
          description: "Soft glazed donut with chocolate topping.",
        ),
      ],
    ),

    // ===================================================================
    FoodPlaceModel(
      id: "fast_bites",
      name: "Museum Fast Bites",
      description:
          "Quick snacks and fast meals perfect for a short break during your visit.",
      image: "assets/images/food/fast_bites.jpg",
      location: "Food Court",
      menu: [
        FoodItemModel(
          id: "fast_burger",
          name: "Fast Burger",
          image: "assets/images/food/fast_burger.jpg",
          price: 95,
          description: "Quick classic burger perfect for a fast bite.",
        ),

        FoodItemModel(
          id: "pizza_slice",
          name: "Pizza Slice",
          image: "assets/images/food/pizza_slice.jpg",
          price: 70,
          description: "Hot cheesy pizza slice ready to go.",
        ),

        FoodItemModel(
          id: "taco",
          name: "Beef Taco",
          image: "assets/images/food/taco.jpg",
          price: 80,
          description: "Mexican style taco with beef and fresh toppings.",
        ),

        FoodItemModel(
          id: "shawarma",
          name: "Chicken Shawarma Wrap",
          image: "assets/images/food/shawarma.jpg",
          price: 85,
          description: "Middle eastern chicken shawarma wrap.",
        ),

        FoodItemModel(
          id: "loaded_fries",
          name: "Loaded Fries",
          image: "assets/images/food/loaded_fries.jpg",
          price: 65,
          description: "Fries topped with melted cheese and sauce.",
        ),

        FoodItemModel(
          id: "soft_drink",
          name: "Soft Drink",
          image: "assets/images/food/soft_drink.jpg",
          price: 35,
          description: "Refreshing cold soda drink.",
        ),

        FoodItemModel(
          id: "chicken_sandwich",
          name: "Chicken Sandwich",
          image: "assets/images/food/chicken_sandwich.jpg",
          price: 90,
          description: "Grilled chicken sandwich with lettuce and sauce.",
        ),

        FoodItemModel(
          id: "fried_chicken",
          name: "Fried Chicken",
          image: "assets/images/food/fried_chicken.jpg",
          price: 110,
          description: "Crispy fried chicken pieces with spices.",
        ),
      ],
    ),
  ];
}
