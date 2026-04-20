import 'package:flutter/material.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/views/learn/widgets/learn_card.dart';
import 'package:gem_museum_app/widgets/layout/main_layout.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;

    final horizontalPadding = (width * 0.04).clamp(10.0, 10.0);
    final cardPadding = (width * 0.045).clamp(18.0, 26.0);
    final cardSpacing = (width * 0.03).clamp(12.0, 18.0);

    return MainLayout(
      currentRoute: AppRoutes.learn,
      child: Scaffold(
        backgroundColor: Colors.black,

        /// APP BAR
        appBar: AppBar(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
          title: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Learn & Education",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 2),
              Text(
                "Ancient Egypt Knowledge Hub",
                style: TextStyle(fontSize: 12, color: Colors.white60),
              ),
            ],
          ),
        ),

        /// BODY
        body: Align(
          alignment: Alignment.topCenter,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),

            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: width * 0.08,
              ),

              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),

                child: Container(
                  padding: EdgeInsets.fromLTRB(
                    cardPadding,
                    cardPadding,
                    cardPadding,
                    cardPadding + 4,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xFF111111),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: Colors.white10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(120),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// TITLE
                      const Text(
                        "Explore Ancient Knowledge",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "Interactive learning experiences inspired by ancient Egypt.",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),

                      SizedBox(height: width * 0.05),

                      /// INTRO CARD
                      Container(
                        padding: EdgeInsets.all(cardPadding),

                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(10),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white12),
                        ),

                        child: const Row(
                          children: [
                            Icon(Icons.school, color: Colors.amber, size: 28),
                            SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                "Learn about hieroglyphs, explore ancient temples, and discover the civilization that shaped human history.",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: width * 0.06),

                      /// MODULE TITLE
                      const Text(
                        "Learning Modules",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: width * 0.04),

                      /// CARDS
                      Row(
                        children: [
                          Expanded(
                            child: LearnCard(
                              title: "Hieroglyphs Basics",
                              icon: Icons.menu_book,
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.hieroglyphs,
                                );
                              },
                            ),
                          ),

                          SizedBox(width: cardSpacing),

                          Expanded(
                            child: LearnCard(
                              title: "Virtual Tours",
                              icon: Icons.map,
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.virtualTours,
                                );
                              },
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: width * 0.04),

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
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
