import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/booking_controller.dart';
import '../../controllers/auth_controller.dart';
import 'widgets/booking_card.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final auth = context.read<AuthController>();
      context.read<BookingController>().loadBookings(isAdmin: auth.isAdmin);
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<BookingController>();

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text("My Bookings"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: controller.isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFFD4AF37)),
            )
          : controller.bookings.isEmpty
          ? const Center(
              child: Text(
                "No bookings yet",
                style: TextStyle(color: Colors.white70),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.bookings.length,
              itemBuilder: (context, index) {
                final booking = controller.bookings[index];

                return BookingCard(booking: booking);
              },
            ),
    );
  }
}
