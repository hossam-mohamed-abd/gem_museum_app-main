import 'package:flutter/material.dart';
import 'package:gem_museum_app/views/plans/widgets/booking_information.dart';
import 'package:gem_museum_app/views/plans/widgets/booking_summary.dart';
import 'package:provider/provider.dart';

import '../../controllers/booking_controller.dart';
import '../../models/plan_model.dart';

import 'widgets/booking_hero.dart';
import 'widgets/plan_info_card.dart';
import 'widgets/ticket_counter.dart';

class BookingScreen extends StatelessWidget {
  final PlanModel plan;

  const BookingScreen({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BookingController(),

      child: Scaffold(
        backgroundColor: Colors.black,

        appBar: AppBar(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Color(0xFFD4AF37)),

          title: const Text(
            "Book Your Visit",
            style: TextStyle(
              color: Color(0xFFD4AF37),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        body: Consumer<BookingController>(
          builder: (context, controller, child) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const BookingHero(),

                  const SizedBox(height: 16),

                  PlanInfoCard(plan: plan),

                  const SizedBox(height: 24),

                  Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Select Your Tickets",
                          style: TextStyle(
                            color: Color(0xFFD4AF37),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Divider(color: Color(0xFFD4AF37), thickness: 0.6),

                        const SizedBox(height: 16),

                        TicketCounter(
                          title: "Adult",
                          subtitle: "Full price (no discount)",
                          price: controller.adultPrice,
                          count: controller.adult,
                          onAdd: controller.addAdult,
                          onRemove: controller.removeAdult,
                        ),

                        const SizedBox(height: 12),

                        TicketCounter(
                          title: "Child",
                          subtitle:
                              "Childs pay 40% of base price (60% discount)",
                          price: controller.childPrice,
                          count: controller.child,
                          onAdd: controller.addChild,
                          onRemove: controller.removeChild,
                        ),

                        const SizedBox(height: 12),

                        TicketCounter(
                          title: "Student",
                          subtitle: "Student discount ticket",
                          price: controller.studentPrice,
                          count: controller.student,
                          onAdd: controller.addStudent,
                          onRemove: controller.removeStudent,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  const BookingInformation(),

                  const SizedBox(height: 24),

                  BookingSummary(plan: plan),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
