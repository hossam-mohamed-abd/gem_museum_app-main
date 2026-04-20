import 'package:flutter/material.dart';

class BookingHero extends StatelessWidget {
  const BookingHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          image: AssetImage("assets/images/tickets_banner.jpg"),
          fit: BoxFit.cover,
        ),
      ),

      child: Container(
        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.black.withAlpha(150),
        ),

        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(
              "Book Your Tickets",
              style: TextStyle(
                fontSize: 22,
                color: Color(0xFFD4AF37),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 6),

            SizedBox(
              width: 260,
              child: Text(
                "Choose your tickets and complete your reservation easily",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, height: 1.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
