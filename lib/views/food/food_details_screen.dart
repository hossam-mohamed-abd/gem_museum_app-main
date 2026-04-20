import 'package:flutter/material.dart';
import '../../models/food_place_model.dart';
import '../../widgets/layout/main_layout.dart';
import '../../core/routes/app_routes.dart';

class FoodDetailsScreen extends StatelessWidget {
  final FoodPlaceModel place;

  const FoodDetailsScreen({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    final menu = place.menu;

    return MainLayout(
      currentRoute: AppRoutes.food,

      child: Scaffold(
        backgroundColor: Colors.black,

        body: CustomScrollView(
          slivers: [
            /// صورة المطعم
            SliverAppBar(
              backgroundColor: Colors.black,
              expandedHeight: 260,
              pinned: true,

              flexibleSpace: FlexibleSpaceBar(
                background: Image.asset(place.image, fit: BoxFit.cover),
              ),
            ),

            /// المحتوى
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// اسم المطعم
                    Text(
                      place.name,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// الوصف
                    Text(
                      place.description,
                      style: const TextStyle(color: Colors.grey, height: 1.6),
                    ),

                    const SizedBox(height: 30),

                    /// عنوان المينيو
                    const Text(
                      "Menu",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// Grid الأكل
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),

                      itemCount: menu.length,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 20,
                            crossAxisSpacing: 20,
                            childAspectRatio: 0.64,
                          ),

                      itemBuilder: (_, index) {
                        final item = menu[index];

                        return Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E1E1E),
                            borderRadius: BorderRadius.circular(18),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// الصورة
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(18),
                                ),
                                child: Image.asset(
                                  item.image,
                                  height: 120,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              /// النصوص
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    /// الاسم
                                    Text(
                                      item.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    /// السعر
                                    Text(
                                      "\$${item.price}",
                                      style: const TextStyle(
                                        color: Colors.amber,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    /// الوصف
                                    Text(
                                      item.description,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
