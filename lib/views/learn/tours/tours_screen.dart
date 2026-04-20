import 'package:flutter/material.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/widgets/layout/main_layout.dart';
import 'data/tours_data.dart';
import 'widgets/tour_card.dart';

class ToursScreen extends StatelessWidget {
  const ToursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tours = ToursData.tours;

    return MainLayout(
      currentRoute: AppRoutes.learn,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          iconTheme: const IconThemeData(color: Colors.white),
          centerTitle: true,
          title: const Text(
            "Virtual Tours",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: tours.length,
          itemBuilder: (context, index) {
            final tour = tours[index];

            return TourCard(
              tour: tour,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.tourDetails,
                  arguments: tour,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
