import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:gem_museum_app/controllers/artifacts_controller.dart';
import 'package:gem_museum_app/controllers/booking_controller.dart';
import 'package:gem_museum_app/controllers/donation_controller.dart';
import 'package:gem_museum_app/controllers/events_controller.dart';
import 'package:gem_museum_app/controllers/hieroglyph_controller.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/core/routes/route_generator.dart';
import 'package:provider/provider.dart';
import 'controllers/auth_controller.dart';
import 'controllers/home_controller.dart';
import 'services/auth_service.dart';
import 'firebase/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (_) {}

  runApp(
    MultiProvider(
      providers: [
        Provider<AuthService>(create: (_) => AuthService()),

        ChangeNotifierProvider<AuthController>(
          create: (context) => AuthController(context.read<AuthService>()),
        ),

        ChangeNotifierProvider(create: (_) => EventsController()),
        ChangeNotifierProvider(create: (_) => HomeController()),
        ChangeNotifierProvider(
          create: (_) => ArtifactsController()..loadArtifacts(),
        ),

        ChangeNotifierProvider(create: (_) => HieroglyphController()),

        ChangeNotifierProvider(create: (_) => DonationController()),
        ChangeNotifierProvider(create: (_) => BookingController()),
      ],
      child: const MuseumApp(),
    ),
  );
}

class MuseumApp extends StatelessWidget {
  const MuseumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Grand Egyptian Museum",
      initialRoute: AppRoutes.splash,
      onGenerateRoute: RouteGenerator.generate,
    );
  }
}
