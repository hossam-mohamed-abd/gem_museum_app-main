import 'package:flutter/material.dart';
import 'package:gem_museum_app/models/plan_model.dart';
import 'package:gem_museum_app/views/plans/widgets/booking_information.dart';
import 'package:provider/provider.dart';

import '../../../controllers/booking_controller.dart';

class BookingSummary extends StatelessWidget {
  final PlanModel plan;

  const BookingSummary({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<BookingController>();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Center(
            child: Text(
              "Booking Summary",
              style: TextStyle(
                color: Color(0xFFD4AF37),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 12),

          const Divider(
            color: Color(0xFFD4AF37),
            thickness: 0.6,
          ),

          const SizedBox(height: 12),

          if (controller.adult > 0)
            _summaryRow(
              "Adult x ${controller.adult}",
              "${controller.adult * controller.adultPrice} EGP",
            ),

          if (controller.child > 0)
            _summaryRow(
              "Child x ${controller.child}",
              "${controller.child * controller.childPrice} EGP",
            ),

          if (controller.student > 0)
            _summaryRow(
              "Student x ${controller.student}",
              "${controller.student * controller.studentPrice} EGP",
            ),

          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),

          _summaryRow("Subtotal", "${controller.subtotal} EGP"),

          _summaryRow("Discount", "-0 EGP"),

          _summaryRow("Plan Base Price", "${plan.price} EGP"),

          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              const Text(
                "Total:",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                "${controller.subtotal} EGP",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD4AF37),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              onPressed: () async {

                /// NO TICKETS
                if (!controller.hasTickets) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please select at least one ticket"),
                    ),
                  );
                  return;
                }

                /// FORM VALIDATION
                if (!BookingInformation.validateForm()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please complete your information"),
                    ),
                  );
                  return;
                }

                /// SAVE BOOKING
                await controller.saveBooking(
                  planName: plan.title,
                  visitDate: BookingInformation.visitDateValue,
                  visitTime: BookingInformation.visitTimeValue,
                );

                /// RESET FORM
                BookingInformation.resetForm();

                /// RESET TICKETS
                controller.resetTickets();

                /// RETURN TO PLANS
                Navigator.pop(context);
              },

              child: const Text(
                "Proceed To Payment",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),

          const Center(
            child: Text(
              "* Please complete your information before payment",
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Text(
            title,
            style: const TextStyle(color: Colors.white70),
          ),

          Text(
            value,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}