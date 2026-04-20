import 'package:flutter/material.dart';

class DonateRestorationSection extends StatelessWidget {
  const DonateRestorationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Restoration in Action",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.amber,
            ),
          ),

          SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: _RestorationCard(
                  image: "assets/images/donate/restoration_before.jpg",
                  title: "Before Restoration",
                ),
              ),

              SizedBox(width: 12),

              Expanded(
                child: _RestorationCard(
                  image: "assets/images/donate/restoration_after.jpg",
                  title: "After Restoration",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RestorationCard extends StatelessWidget {
  final String image;
  final String title;

  const _RestorationCard({required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),

            child: Image.asset(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),

            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
