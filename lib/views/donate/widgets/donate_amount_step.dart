import 'package:flutter/material.dart';
import '../../../controllers/donation_controller.dart';

class DonateAmountStep extends StatefulWidget {
  final DonationController controller;

  const DonateAmountStep({super.key, required this.controller});

  @override
  State<DonateAmountStep> createState() => _DonateAmountStepState();
}

class _DonateAmountStepState extends State<DonateAmountStep> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(
          value: widget.controller.amount.toDouble(),

          min: 50,
          max: 1000,
          divisions: 19,

          activeColor: const Color(0xFFD4AF37),

          label: widget.controller.amount.toString(),

          onChanged: (value) {
            setState(() {
              widget.controller.setAmount(value.toInt());
            });
          },
        ),

        Text(
          "${widget.controller.amount} EGP",
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.amber,
          ),
        ),
      ],
    );
  }
}
