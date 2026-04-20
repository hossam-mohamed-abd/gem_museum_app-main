import 'package:flutter/material.dart';
import '../../../../models/hieroglyph_model.dart';

class HieroglyphDetailsSheet extends StatelessWidget {
  final HieroglyphModel glyph;

  const HieroglyphDetailsSheet({super.key, required this.glyph});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            glyph.symbol,
            style: const TextStyle(fontSize: 60, color: Colors.white),
          ),

          const SizedBox(height: 12),

          Text(
            glyph.name,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

            decoration: BoxDecoration(
              color: Colors.amber.withAlpha(40),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Text(
              glyph.category,
              style: const TextStyle(color: Colors.amber),
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            "Ancient Egyptian hieroglyph used in temple inscriptions and historical texts.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 20),
          Text(
            "Gardiner Code: ${glyph.gardinerCode}",
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
