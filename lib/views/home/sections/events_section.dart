import 'package:flutter/material.dart';
import 'package:gem_museum_app/views/events/widgets/event_card.dart';
import 'package:gem_museum_app/widgets/skeleton/skeleton_card.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../controllers/home_controller.dart';
import '../../../core/routes/app_routes.dart';
import '../widgets/section_title.dart';

class EventsSection extends StatelessWidget {
  const EventsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (context, controller, _) {
        if (controller.isLoading) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child:  Skeletonizer(
                enabled: true,
                child: SkeletonCard(height: 200),
              ),
            ),
          );
        }

        if (controller.events.isEmpty) {
          return const SizedBox();
        }

        final event = controller.events.first;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              SectionTitle(
                title: "Upcoming Events",
                actionText: "See All",
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.events);
                },
              ),

              const SizedBox(height: 18),

              EventCard(
                title: event.title,
                image: event.image,
                subtitle: event.description,
              ),
            ],
          ),
        );
      },
    );
  }
}
