import 'package:flutter/material.dart';

import '../../../models/civilization_model.dart';
import '../../../widgets/layout/main_layout.dart';
import '../../../core/routes/app_routes.dart';

class CivilizationDetailsScreen extends StatelessWidget {
  final CivilizationModel topic;

  const CivilizationDetailsScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: AppRoutes.learn,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: CustomScrollView(
          slivers: [
            /// Top Image
            SliverAppBar(
              backgroundColor: Colors.black,
              expandedHeight: 280,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Hero(
                      tag: topic.id,
                      child: Image.asset(topic.image, fit: BoxFit.cover),
                    ),

                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.center,
                          colors: [Colors.black, Colors.transparent],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// Article content
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Title
                    Text(
                      topic.title,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// Section title
                    const Text(
                      "Overview",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Divider(color: Colors.white12, thickness: 3),

                    /// Long text
                    Text(
                      topic.longDescription,
                      style: const TextStyle(
                        color: Colors.grey,
                        height: 1.8,
                        fontSize: 16,
                      ),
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
