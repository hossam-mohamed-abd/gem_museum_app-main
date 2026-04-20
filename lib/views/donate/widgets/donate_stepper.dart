import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../controllers/donation_controller.dart';

import 'donate_info_step.dart';
import 'donate_amount_step.dart';
import 'donate_payment_step.dart';
import 'donate_confirm_step.dart';

class DonateStepper extends StatefulWidget {
  const DonateStepper({super.key});

  @override
  State<DonateStepper> createState() => _DonateStepperState();
}

class _DonateStepperState extends State<DonateStepper> {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<DonationController>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Make Your Contribution",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.amber,
            ),
          ),

          const SizedBox(height: 5),

          Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.dark(
                primary: Color(0xFFD4AF37),
                secondary: Color(0xFFD4AF37),
              ),
            ),

            child: Form(
              key: formKey,

              child: Stepper(
                currentStep: controller.currentStep,

                onStepContinue: () {
                  if (controller.currentStep == 0) {
                    if (!formKey.currentState!.validate()) return;
                  }

                  controller.nextStep();
                },

                onStepCancel: () {
                  controller.previousStep();
                },

                controlsBuilder: (context, details) {
                  if (controller.currentStep == 3) {
                    return const SizedBox();
                  }

                  return Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      children: [
                        ElevatedButton(
                          onPressed: details.onStepContinue,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD4AF37),
                          ),
                          child: const Text(
                            "Continue",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),

                        const SizedBox(width: 10),

                        TextButton(
                          onPressed: details.onStepCancel,
                          child: const Text(
                            "Back",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),
                      ],
                    ),
                  );
                },

                steps: [
                  Step(
                    title: const Text(
                      "Info",
                      style: TextStyle(color: Colors.white),
                    ),
                    content: DonateInfoStep(controller: controller),
                    isActive: controller.currentStep >= 0,
                  ),

                  Step(
                    title: const Text(
                      "Amount",
                      style: TextStyle(color: Colors.white),
                    ),
                    content: DonateAmountStep(controller: controller),
                    isActive: controller.currentStep >= 1,
                  ),

                  Step(
                    title: const Text(
                      "Payment",
                      style: TextStyle(color: Colors.white),
                    ),
                    content: DonatePaymentStep(controller: controller),
                    isActive: controller.currentStep >= 2,
                  ),

                  Step(
                    title: const Text(
                      "Confirm",
                      style: TextStyle(color: Colors.white),
                    ),
                    content: DonateConfirmStep(controller: controller),
                    isActive: controller.currentStep >= 3,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
