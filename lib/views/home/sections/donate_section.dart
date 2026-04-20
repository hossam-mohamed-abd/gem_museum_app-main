import 'package:flutter/material.dart';
import '../../../core/routes/app_routes.dart';

class DonateSection extends StatelessWidget {
  const DonateSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),

        child: Stack(
          children: [
            Image.asset(
              "assets/images/donate/donate_banner.jpg",
              height: 240,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Container(
              height: 240,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withAlpha(217),
                    Colors.black.withAlpha(51),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            Positioned(
              left: 20,
              right: 20,
              bottom: 20,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Support the Grand Egyptian Museum",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Help us preserve Egypt's ancient heritage and continue creating educational programs.",
                    style: TextStyle(color: Colors.grey, height: 1.4),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber.withAlpha(200),
                        foregroundColor: Colors.black,

                        padding: const EdgeInsets.symmetric(vertical: 8),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),

                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.donate);
                      },

                      child: const Text(
                        "DONATE NOW",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
