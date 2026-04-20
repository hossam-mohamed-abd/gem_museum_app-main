import 'package:flutter/material.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/widgets/layout/main_layout.dart';
import '../../models/event_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class EventDetailsScreen extends StatelessWidget {
  final EventModel event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: AppRoutes.eventDetails,
      child: Scaffold(
        backgroundColor: Colors.black,

        body: CustomScrollView(
          slivers: [
            /// APP BAR
            SliverAppBar(
              backgroundColor: Colors.black,
              expandedHeight: 350,
              pinned: true,

              flexibleSpace: FlexibleSpaceBar(
                background: Hero(
                  tag: event.id,
                  child: CachedNetworkImage(
                    imageUrl: event.image,
                    fit: BoxFit.cover,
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
                      event.title,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 8),

                    /// DATE
                    Row(
                      children: [
                        const Icon(
                          Icons.history,
                          color: Colors.white54,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          event.date,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    /// DESCRIPTION
                    Text(
                      event.description,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// SECTION TITLE
                    const Text(
                      "About this Artifact",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "This artifact originates from the ${event.culture} culture and represents "
                      "a remarkable piece of ancient craftsmanship. Artifacts like this provide "
                      "valuable insight into the artistic traditions, beliefs, and daily life "
                      "of ancient civilizations.",
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.white70,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// INFO CARD
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(15),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.museum, color: Color(0xFFD4AF37)),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Text(
                              "Part of the ${event.culture} collection curated from the Metropolitan Museum of Art.",
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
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
