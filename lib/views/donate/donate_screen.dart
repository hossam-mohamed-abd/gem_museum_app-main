import 'package:flutter/material.dart';
import 'package:gem_museum_app/views/donate/widgets/donate_impact_card.dart';
import 'package:gem_museum_app/views/donate/widgets/donate_restoration_section.dart';
import 'package:gem_museum_app/views/donate/widgets/donate_stat_circle.dart';
import 'package:gem_museum_app/views/donate/widgets/donate_stepper.dart';
import '../../widgets/layout/main_layout.dart';
import '../../core/routes/app_routes.dart';

import 'widgets/donate_hero.dart';

class DonateScreen extends StatelessWidget {
  const DonateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: AppRoutes.donate,

      child: Scaffold(
        backgroundColor: Colors.black,

        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DonateHero(),

              const SizedBox(height: 30),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Why Your Donation Matters",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),

                    SizedBox(height: 20),

                    DonateImpactCard(
                      image: "assets/images/donate/restore_artifacts.jpg",
                      title: "Restore Ancient Artifacts",
                      description:
                          "Your support funds the delicate restoration of priceless artifacts, bringing ancient wonders back to their original glory.",
                    ),

                    DonateImpactCard(
                      image: "assets/images/donate/preserve_mummies.jpg",
                      title: "Preserve Royal Mummies",
                      description:
                          "Advanced preservation techniques help protect Egypt's royal mummies for future generations to study and admire.",
                    ),

                    DonateImpactCard(
                      image: "assets/images/donate/kids_education.jpg",
                      title: "Support Kids Education",
                      description:
                          "Educational programs connect young generations with Egypt's cultural heritage and inspire future historians.",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Your Impact in Action",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),

                    const SizedBox(height: 25),

                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 30,
                      mainAxisSpacing: 30,

                      children: const [
                        DonateStatCircle(
                          value: 0.4,
                          label: "Artifact Restoration",
                        ),

                        DonateStatCircle(
                          value: 0.3,
                          label: "Education Programs",
                        ),

                        DonateStatCircle(value: 0.2, label: "Museum Research"),

                        DonateStatCircle(
                          value: 0.1,
                          label: "Preservation Labs",
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              const DonateRestorationSection(),

              const SizedBox(height: 40),

              const DonateStepper(),

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
