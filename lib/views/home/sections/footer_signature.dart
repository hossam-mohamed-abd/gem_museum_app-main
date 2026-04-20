import 'package:flutter/material.dart';

class FooterSignature extends StatelessWidget {
  const FooterSignature({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),

      child: Column(
        children: [
          Divider(color: Colors.white.withAlpha(20), thickness: 1),

          const SizedBox(height: 20),

          Text(
            "DESIGNED & DEVELOPED BY",
            style: TextStyle(
              color: Colors.white.withAlpha(40),
              fontSize: 10,
              letterSpacing: 1.6,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            "AHMED GODA © 2026",
            style: TextStyle(
              color: Colors.white.withAlpha(50),
              fontSize: 11,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
