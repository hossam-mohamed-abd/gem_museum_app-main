import 'package:flutter/material.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/views/learn/widgets/learn_card.dart';
import '../widgets/section_title.dart';

class LearnSection extends StatelessWidget {
  const LearnSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const SectionTitle(title: "Learn & Education"),

          const SizedBox(height: 18),

          Row(
            children: [
              /// Hieroglyphs
              Expanded(
                child: LearnCard(
                  title: "Hieroglyphs\nBasics",
                  icon: Icons.menu_book,
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.hieroglyphs);
                  },
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: LearnCard(
                  title: "Virtual\nTours",
                  icon: Icons.map,
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.virtualTours);
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          LearnCard(
            large: true,
            title: "Egyptian Civilization",
            subtitle: "Discover the history of ancient Egypt",
            icon: Icons.account_balance,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.civilization);
            },
          ),
        ],
      ),
    );
  }
}
