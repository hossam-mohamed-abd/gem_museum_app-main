import 'package:flutter/material.dart';
import 'package:gem_museum_app/controllers/home_controller.dart';
import 'package:gem_museum_app/views/artifacts/widgets/artifact_card.dart';
import 'package:gem_museum_app/widgets/skeleton/skeleton_card.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../core/routes/app_routes.dart';
import '../widgets/section_title.dart';

class ArtifactsSection extends StatelessWidget {
  const ArtifactsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (context, controller, _) {
        if (controller.isLoading) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Skeletonizer(
                enabled: true,
                child: SkeletonCard(height: 200),
              ),
            ),
          );
        }

        if (controller.artifacts.isEmpty) {
          return const SizedBox();
        }

        final artifact = controller.artifacts.first;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              SectionTitle(
                title: "Artifacts",
                actionText: "See All",
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.artifacts);
                },
              ),

              const SizedBox(height: 18),

              ArtifactCard(
                title: artifact.title,
                period: artifact.period,
                image: artifact.image,
              ),
            ],
          ),
        );
      },
    );
  }
}
