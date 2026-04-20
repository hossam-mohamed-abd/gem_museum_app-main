import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/booking_model.dart';
import '../../../controllers/booking_controller.dart';

class BookingCard extends StatelessWidget {
  final BookingModel booking;

  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                booking.planName,
                style: const TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),

                onPressed: () {
                  context.read<BookingController>().deleteBooking(booking);
                },
              ),
            ],
          ),

          const SizedBox(height: 6),

          /// USER EMAIL
          Text(
            "User: ${booking.userEmail}",
            style: const TextStyle(color: Colors.white38, fontSize: 12),
          ),

          const SizedBox(height: 8),

          Text(
            "Visit Date: ${booking.visitDate}",
            style: const TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 4),

          Text(
            "Visit Time: ${booking.visitTime}",
            style: const TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 4),

          Text(
            "Tickets: ${booking.adult + booking.child + booking.student}",
            style: const TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 4),

          Text(
            "Total: ${booking.total} EGP",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
