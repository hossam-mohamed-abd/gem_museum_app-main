import 'package:flutter/material.dart';
import 'package:gem_museum_app/views/food/data/food_data.dart';

import '../../widgets/layout/main_layout.dart';
import '../../core/routes/app_routes.dart';

import 'widgets/food_card.dart';

class FoodScreen extends StatelessWidget {
  const FoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final places = FoodData.places;

    return MainLayout(
      currentRoute: AppRoutes.food,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: ListView(
          children: [
            /// Hero Banner
            Stack(
              children: [
                Image.asset(
                  "assets/images/food/food_banner.jpg",
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                Container(
                  height: 220,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.center,
                      colors: [Colors.black, Colors.transparent],
                    ),
                  ),
                ),

                const Positioned(
                  left: 20,
                  bottom: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Museum Dining Experience",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 6),

                      Text(
                        "Explore dining options inside the museum",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// Restaurants Title
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Restaurants & Cafés",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Restaurants List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: places.length,
              itemBuilder: (_, index) {
                final place = places[index];

                return FoodCard(
                  place: place,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.foodDetails,
                      arguments: place,
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
