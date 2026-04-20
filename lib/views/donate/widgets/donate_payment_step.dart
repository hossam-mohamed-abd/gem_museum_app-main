import 'package:flutter/material.dart';
import '../../../controllers/donation_controller.dart';

class DonatePaymentStep extends StatefulWidget {
  final DonationController controller;

  const DonatePaymentStep({super.key, required this.controller});

  @override
  State<DonatePaymentStep> createState() => _DonatePaymentStepState();
}

class _DonatePaymentStepState extends State<DonatePaymentStep> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RadioListTile<String>(
          title: const Text(
            "Mobile Cash",
            style: TextStyle(color: Colors.white),
          ),

          subtitle: const Text(
            "010 2100 5850",
            style: TextStyle(color: Colors.white54),
          ),

          value: "Mobile Cash",
          groupValue: widget.controller.paymentMethod,

          onChanged: (value) {
            setState(() {
              widget.controller.setPayment(value!);
            });
          },
        ),

        RadioListTile<String>(
          title: const Text("InstaPay", style: TextStyle(color: Colors.white)),

          subtitle: const Text(
            "010 2100 5850",
            style: TextStyle(color: Colors.white54),
          ),

          value: "InstaPay",
          groupValue: widget.controller.paymentMethod,

          onChanged: (value) {
            setState(() {
              widget.controller.setPayment(value!);
            });
          },
        ),
      ],
    );
  }
}
