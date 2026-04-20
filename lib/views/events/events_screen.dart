import 'package:flutter/material.dart';
import 'package:gem_museum_app/controllers/home_controller.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/core/theme/app_theme.dart';
import 'package:gem_museum_app/views/events/widgets/events_grid_card.dart';
import 'package:gem_museum_app/views/events/widgets/featured_event_card.dart';
import 'package:gem_museum_app/widgets/layout/main_layout.dart';
import 'package:gem_museum_app/widgets/skeleton/skeleton_card.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: AppRoutes.events,
      child: Scaffold(
        backgroundColor: Colors.black,

        appBar: AppBar(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,

          title: const Text(
            "Upcoming Events",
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
            /// loading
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

            /// لو مفيش events
            if (controller.events.isEmpty) {
              return const Center(
                child: Text(
                  "No events available",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            final featured = controller.events.first;
            final gridEvents = controller.events.skip(1).toList();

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

                  /// FEATURED EVENT
                  FeaturedEventCard(event: featured),

                  const SizedBox(height: 30),

                  /// SECTION TITLE
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "More Curations",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// GRID EVENTS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),

                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),

                      itemCount: gridEvents.length,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: .75,
                          ),

                      itemBuilder: (context, index) {
                        final event = gridEvents[index];

                        return EventsGridCard(event: event);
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
