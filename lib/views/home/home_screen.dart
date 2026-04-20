import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gem_museum_app/controllers/home_controller.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/widgets/layout/main_layout.dart';

import 'sections/about_section.dart';
import 'sections/artifacts_section.dart';
import 'sections/donate_section.dart';
import 'sections/events_section.dart';
import 'sections/food_section.dart';
import 'sections/footer_signature.dart';
import 'sections/hero_section.dart';
import 'sections/learn_section.dart';
import 'widgets/home_content_container.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeController>().loadHomeData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: AppRoutes.home,

      child: Scaffold(
        backgroundColor: Colors.black,

        appBar: AppBar(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,

          title: const Text(
            'Grand Egyptian Museum',
            style: TextStyle(
              color: Color(0xFFD4AF37),
              fontWeight: FontWeight.w600,
              letterSpacing: 1.5,
            ),
          ),
        ),

        body: const CustomScrollView(
          physics: BouncingScrollPhysics(),

          slivers: [
            SliverToBoxAdapter(child: HeroSection()),

            SliverToBoxAdapter(
              child: HomeContentContainer(
                children: [
                  EventsSection(),

                  ArtifactsSection(),

                  LearnSection(),

                  FoodSection(),

                  DonateSection(),

                  AboutSection(),

                  FooterSignature(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
