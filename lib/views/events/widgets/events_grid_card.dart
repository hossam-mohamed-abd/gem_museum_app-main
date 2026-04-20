import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/core/theme/app_theme.dart';
import 'package:gem_museum_app/models/event_model.dart';

class EventsGridCard extends StatelessWidget {
  final EventModel event;

  const EventsGridCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.eventDetails, arguments: event);
      },

      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: const Color(0xFF151515),

          boxShadow: [
            BoxShadow(
              color: const Color(0xFF000000).withAlpha(160),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// IMAGE
              Expanded(
                child: Hero(
                  tag: event.id,
                  child: CachedNetworkImage(
                    imageUrl: event.image,
                    fit: BoxFit.cover,
                    width: double.infinity,

                    placeholder: (context, url) =>
                        const Center(child: CircularProgressIndicator(color: AppTheme.gold)),

                    errorWidget: (context, url, error) => Container(
                      color: Colors.black,
                      child: const Icon(
                        Icons.image_not_supported,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),

              /// CONTENT
              Padding(
                padding: const EdgeInsets.all(14),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TITLE
                    Text(
                      event.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 4),

                    /// DATE
                    Text(
                      event.date,
                      style: const TextStyle(
                        color: Color(0xFFB0B0B0),
                        fontSize: 12,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// EXPLORE
                    const Row(
                      children: [
                        Text(
                          "Explore",
                          style: TextStyle(
                            color: Color(0xFFD4AF37),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(width: 4),

                        Icon(
                          Icons.arrow_forward,
                          size: 16,
                          color: Color(0xFFD4AF37),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
