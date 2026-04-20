import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/tour_model.dart';
import '../../../controllers/artifacts_controller.dart';
import '../../../widgets/layout/main_layout.dart';
import '../../../core/routes/app_routes.dart';

import 'widgets/artifact_row.dart';
import 'widgets/artifact_skeleton_row.dart';

class TourDetailsScreen extends StatelessWidget {
  final TourModel tour;

  const TourDetailsScreen({super.key, required this.tour});

  @override
  Widget build(BuildContext context) {
    final artifactsController = context.watch<ArtifactsController>();
    final isLoading = artifactsController.isLoading;

    final relatedArtifacts = artifactsController.artifacts.take(10).toList();

    final firstRow = relatedArtifacts.take(5).toList();
    final secondRow = relatedArtifacts.skip(5).take(5).toList();

    return MainLayout(
      currentRoute: AppRoutes.learn,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: CustomScrollView(
          slivers: [
            /// صورة الجولة
            SliverAppBar(
              backgroundColor: Colors.black,
              expandedHeight: 280,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Image.asset(tour.image, fit: BoxFit.cover),
              ),
            ),

            /// المحتوى
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tour.title,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "About this tour",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      tour.longDescription,
                      style: const TextStyle(color: Colors.grey, height: 1.6),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "Related Artifacts",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 16),

                    if (isLoading) ...[
                      const ArtifactSkeletonRow(),
                      const SizedBox(height: 16),
                      const ArtifactSkeletonRow(),
                    ] else ...[
                      ArtifactRow(artifacts: firstRow),
                      const SizedBox(height: 16),
                      ArtifactRow(artifacts: secondRow),
                    ],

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
