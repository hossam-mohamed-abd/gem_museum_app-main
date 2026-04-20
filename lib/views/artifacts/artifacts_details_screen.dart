import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/core/theme/app_theme.dart';
import 'package:gem_museum_app/models/artifact_model.dart';
import 'package:gem_museum_app/widgets/layout/main_layout.dart';

class ArtifactsDetailsScreen extends StatelessWidget {
  final ArtifactModel artifact;

  const ArtifactsDetailsScreen({super.key, required this.artifact});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: AppRoutes.artifactDetails,

      child: Scaffold(
        backgroundColor: Colors.black,

        body: CustomScrollView(
          slivers: [
            /// HERO IMAGE
            SliverAppBar(
              backgroundColor: Colors.black,
              expandedHeight: 360,
              pinned: true,

              flexibleSpace: FlexibleSpaceBar(
                background: Hero(
                  tag: artifact.id,
                  child: CachedNetworkImage(
                    imageUrl: artifact.image,
                    fit: BoxFit.cover,

                    placeholder: (_, __) => const Center(
                      child: CircularProgressIndicator(color: AppTheme.gold),
                    ),

                    errorWidget: (_, __, ___) => const Icon(
                      Icons.image_not_supported,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            /// CONTENT
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TITLE
                    Text(
                      artifact.title,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// PERIOD + CULTURE
                    Row(
                      children: [
                        const Icon(
                          Icons.history,
                          size: 18,
                          color: Colors.white54,
                        ),

                        const SizedBox(width: 6),

                        Text(
                          artifact.period,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(width: 14),

                        const Icon(
                          Icons.public,
                          size: 18,
                          color: Colors.white54,
                        ),

                        const SizedBox(width: 6),

                        Text(
                          artifact.culture,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 26),

                    /// DESCRIPTION
                    Text(
                      artifact.description,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 36),

                    /// ABOUT SECTION
                    const Text(
                      "About this Artifact",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "This artifact originates from the ${artifact.culture} civilization. "
                      "Objects like this reveal the craftsmanship, beliefs, and artistic traditions "
                      "that shaped ancient societies. Each artifact provides a window into daily life "
                      "and the cultural identity of the people who created it.",
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.white70,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 36),

                    /// INFO CARD
                    Container(
                      padding: const EdgeInsets.all(18),

                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(15),
                        borderRadius: BorderRadius.circular(18),
                      ),

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.museum, color: AppTheme.gold),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Text(
                              "Part of the ${artifact.culture} collection curated from "
                              "the Metropolitan Museum of Art. The museum preserves "
                              "artifacts like this to educate visitors about the rich "
                              "history of ancient civilizations.",
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 50),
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
