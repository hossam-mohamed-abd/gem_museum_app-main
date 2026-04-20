import 'package:flutter/material.dart';
import 'package:gem_museum_app/views/learn/hieroglyphs/widgets/hieroglyph_details_sheet.dart';
import '../../../../models/hieroglyph_model.dart';

class HieroglyphCard extends StatelessWidget {
  final HieroglyphModel glyph;

  const HieroglyphCard({super.key, required this.glyph});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),

      onTap: () {
        FocusScope.of(context).unfocus();

        _showDetails(context);
      },

      child: Container(
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(18),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              glyph.symbol,
              style: const TextStyle(fontSize: 46, color: Colors.white),
            ),

            const SizedBox(height: 10),

            Text(
              glyph.name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 6),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.amber.withAlpha(40),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                glyph.category,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.amber,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,

      backgroundColor: const Color(0xFF1E1E1E),

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),

      isScrollControlled: true,

      builder: (context) {
        FocusScope.of(context).unfocus();

        return HieroglyphDetailsSheet(glyph: glyph);
      },
    );
  }
}
