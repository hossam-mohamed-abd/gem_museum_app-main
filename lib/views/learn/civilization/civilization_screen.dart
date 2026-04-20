import 'package:flutter/material.dart';
import 'package:gem_museum_app/views/learn/civilization/data/civilization_data.dart';
import '../../../core/routes/app_routes.dart';
import '../../../widgets/layout/main_layout.dart';

import 'widgets/civilization_card.dart';

class CivilizationScreen extends StatelessWidget {
  const CivilizationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topics = CivilizationData.topics;

    return MainLayout(
      currentRoute: AppRoutes.learn,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          foregroundColor: Colors.white,
          centerTitle: true,
          title: const Text(
            "Egyptian Civilization",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.black,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: topics.length,
          itemBuilder: (_, index) {
            final topic = topics[index];

            return CivilizationCard(
              topic: topic,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.civilizationDetails,
                  arguments: topic,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
