import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gem_museum_app/core/theme/app_theme.dart';

class ArtifactCard extends StatelessWidget {
  final String title;
  final String period;
  final String image;

  const ArtifactCard({
    super.key,
    required this.title,
    required this.period,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),

      child: Stack(
        children: [
          /// IMAGE
          SizedBox(
            height: 200,
            width: double.infinity,

            child: CachedNetworkImage(
              imageUrl: image,
              fit: BoxFit.cover,

              placeholder: (_, __) => const Center(
                child: CircularProgressIndicator(color: AppTheme.gold),
              ),

              errorWidget: (_, __, ___) =>
                  const Icon(Icons.image_not_supported),
            ),
          ),

          /// GRADIENT
          Container(
            height: 200,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black87, Colors.transparent],
              ),
            ),
          ),

          /// BADGE
          Positioned(
            top: 14,
            left: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

              decoration: BoxDecoration(
                color: const Color(0xFFD4AF37),
                borderRadius: BorderRadius.circular(20),
              ),

              child: const Text(
                "ARTIFACT",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          /// TEXT
          Positioned(
            left: 18,
            right: 18,
            bottom: 20,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  period,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
