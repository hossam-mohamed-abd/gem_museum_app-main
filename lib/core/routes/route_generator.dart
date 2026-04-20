import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gem_museum_app/models/artifact_model.dart';
import 'package:gem_museum_app/models/civilization_model.dart';
import 'package:gem_museum_app/models/event_model.dart';
import 'package:gem_museum_app/models/food_place_model.dart';
import 'package:gem_museum_app/models/plan_model.dart';
import 'package:gem_museum_app/models/tour_model.dart';
import 'package:gem_museum_app/views/artifacts/artifacts_details_screen.dart';
import 'package:gem_museum_app/views/artifacts/artifacts_screen.dart';
import 'package:gem_museum_app/views/auth/login_screen.dart';
import 'package:gem_museum_app/views/auth/register_screen.dart';
import 'package:gem_museum_app/views/donate/donate_screen.dart';
import 'package:gem_museum_app/views/events/event_details_screen.dart';
import 'package:gem_museum_app/views/events/events_screen.dart';
import 'package:gem_museum_app/views/food/food_details_screen.dart';
import 'package:gem_museum_app/views/food/food_screen.dart';
import 'package:gem_museum_app/views/home/home_screen.dart';
import 'package:gem_museum_app/views/learn/civilization/civilization_details_screen.dart';
import 'package:gem_museum_app/views/learn/civilization/civilization_screen.dart';
import 'package:gem_museum_app/views/learn/hieroglyphs/hieroglyphs_screen.dart';
import 'package:gem_museum_app/views/learn/learn_screen.dart';
import 'package:gem_museum_app/views/learn/tours/tour_details_screen.dart';
import 'package:gem_museum_app/views/learn/tours/tours_screen.dart';
import 'package:gem_museum_app/views/plans/booking_screen.dart';
import 'package:gem_museum_app/views/plans/plans_screen.dart';
import 'package:gem_museum_app/views/profile/account_screen.dart';
import 'package:gem_museum_app/views/splash/splash_screen.dart';
import 'package:gem_museum_app/widgets/form/login_required_sheet.dart';

import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generate(RouteSettings settings) {
    final user = FirebaseAuth.instance.currentUser;

    final publicRoutes = [
      AppRoutes.home,
      AppRoutes.login,
      AppRoutes.register,
      AppRoutes.profile,
      AppRoutes.splash,
    ];

    // لو اليوزر Guest ويحاول فتح شاشة secure
    if (user == null && !publicRoutes.contains(settings.name)) {
      return MaterialPageRoute(
        builder: (context) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            LoginRequiredSheet.show(context);
          });

          return const HomeScreen();
        },
      );
    }

    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case AppRoutes.events:
        return MaterialPageRoute(builder: (_) => const EventsScreen());
      case AppRoutes.eventDetails:
        final event = settings.arguments as EventModel;

        return MaterialPageRoute(
          builder: (_) => EventDetailsScreen(event: event),
        );

      case AppRoutes.artifacts:
        return MaterialPageRoute(builder: (_) => const ArtifactsScreen());

      case AppRoutes.artifactDetails:
        final artifact = settings.arguments as ArtifactModel;

        return MaterialPageRoute(
          builder: (_) => ArtifactsDetailsScreen(artifact: artifact),
        );

      case AppRoutes.learn:
        return MaterialPageRoute(builder: (_) => const LearnScreen());

      case AppRoutes.hieroglyphs:
        return MaterialPageRoute(builder: (_) => const HieroglyphsScreen());

      case AppRoutes.virtualTours:
        return MaterialPageRoute(builder: (_) => const ToursScreen());

      case AppRoutes.tourDetails:
        final tour = settings.arguments as TourModel;
        return MaterialPageRoute(builder: (_) => TourDetailsScreen(tour: tour));

      case AppRoutes.civilization:
        return MaterialPageRoute(builder: (_) => const CivilizationScreen());
      case AppRoutes.civilizationDetails:
        final topic = settings.arguments as CivilizationModel;

        return MaterialPageRoute(
          builder: (_) => CivilizationDetailsScreen(topic: topic),
        );

      case AppRoutes.food:
        return MaterialPageRoute(builder: (_) => const FoodScreen());

      case AppRoutes.foodDetails:
        final place = settings.arguments as FoodPlaceModel;

        return MaterialPageRoute(
          builder: (_) => FoodDetailsScreen(place: place),
        );

      case AppRoutes.donate:
        return MaterialPageRoute(builder: (_) => const DonateScreen());

      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const AccountScreen());

      case AppRoutes.plans:
        return MaterialPageRoute(builder: (_) => const PlansScreen());

      case AppRoutes.booking:
        final plan = settings.arguments as PlanModel;

        return MaterialPageRoute(builder: (_) => BookingScreen(plan: plan));

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Route not found"))),
        );
    }
  }
}
