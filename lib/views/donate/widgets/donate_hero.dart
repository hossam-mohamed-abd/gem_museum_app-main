import 'package:flutter/material.dart';

class DonateHero extends StatelessWidget {
  const DonateHero({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,

      child: Stack(
        children: [
          Image.asset(
            "assets/images/donate/donate_banner.jpg",
            width: double.infinity,
            height: 280,
            fit: BoxFit.cover,
          ),

          Container(
            height: 280,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withAlpha(220),
                  Colors.black.withAlpha(120),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          const Positioned(
            left: 24,
            right: 24,
            bottom: 30,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Preserve Egypt's Heritage",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  "Your donation protects 7,000 years of history",
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
