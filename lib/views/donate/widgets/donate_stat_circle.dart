import 'package:flutter/material.dart';

class DonateStatCircle extends StatelessWidget {
  final double value;
  final String label;

  const DonateStatCircle({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 80,
          height: 80,

          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: 1,
                strokeWidth: 6,
                color: Colors.grey.shade800,
              ),

              CircularProgressIndicator(
                value: value,
                strokeWidth: 6,
                color: Colors.amber,
              ),

              Text(
                "${(value * 100).toInt()}%",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ],
    );
  }
}
