import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../controllers/donation_controller.dart';
import 'thank_you_sheet.dart';

class DonateConfirmStep extends StatelessWidget {
  const DonateConfirmStep({super.key, required DonationController controller});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<DonationController>();

    return Column(
      children: [
        /// SUMMARY CARD
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(16),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Name: ${controller.name}",
                style: const TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 8),

              Text(
                "Email: ${controller.email}",
                style: const TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 8),

              Text(
                "Amount: ${controller.amount} EGP",
                style: const TextStyle(
                  color: Color(0xFFD4AF37),
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                "Payment: ${controller.paymentMethod}",
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),

        const SizedBox(height: 25),

        /// COMPLETE BUTTON
        SizedBox(
          width: double.infinity,
          height: 55,

          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD4AF37),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),

            onPressed: () async {
              final donationController = context.read<DonationController>();

              /// حفظ الدونيشن
              await donationController.saveDonation();
              donationController.resetForm();

              if (!context.mounted) return;

              /// إظهار الشيت مباشرة
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (_) => const ThankYouSheet(),
              );
            },

            child: const Text(
              "Complete Donation",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
