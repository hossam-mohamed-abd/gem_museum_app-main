import 'package:flutter/material.dart';
import 'package:gem_museum_app/controllers/home_controller.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/core/theme/app_theme.dart';
import 'package:gem_museum_app/views/artifacts/widgets/artifacts_grid_card.dart';
import 'package:gem_museum_app/views/artifacts/widgets/featured_artifact_card.dart';
import 'package:gem_museum_app/widgets/layout/main_layout.dart';
import 'package:gem_museum_app/widgets/skeleton/skeleton_card.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ArtifactsScreen extends StatelessWidget {
  const ArtifactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: AppRoutes.artifacts,
      child: Scaffold(
        backgroundColor: Colors.black,

        appBar: AppBar(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,

          title: const Text(
            "Museum Artifacts",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.white,
            ),
          ),

          leading: Navigator.canPop(context)
              ? IconButton(
                  icon: const Icon(Icons.arrow_back),
                  color: Colors.white,
                  onPressed: () => Navigator.pop(context),
                )
              : null,
        ),

        body: Consumer<HomeController>(
          builder: (context, controller, _) {
            if (controller.isLoading) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  itemCount: 6,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: .75,
                  ),
                  itemBuilder: (_, __) {
                    return const Skeletonizer(
                      enabled: true,
                      child: SkeletonCard(height: 220),
                    );
                  },
                ),
              );
            }

            if (controller.artifacts.isEmpty) {
              return const Center(
                child: Text(
                  "No artifacts available",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            final featured = controller.artifacts.first;
            final gridArtifacts = controller.artifacts.skip(1).toList();

            return RefreshIndicator(
              color: AppTheme.gold,

              onRefresh: () async {
                await context.read<HomeController>().loadHomeData(
                  forceRefresh: true,
                );
              },

              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const SizedBox(height: 20),

                  FeaturedArtifactCard(artifact: featured),

                  const SizedBox(height: 30),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "More Artifacts",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),

                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),

                      itemCount: gridArtifacts.length,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: .75,
                          ),

                      itemBuilder: (context, index) {
                        final artifact = gridArtifacts[index];

                        return ArtifactsGridCard(artifact: artifact);
                      },
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
