import 'package:flutter/material.dart';
import '../../models/plan_model.dart';
import 'widgets/plan_card.dart';

class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final plans = [
      PlanModel(
        title: "Sun Court Terrace",
        halls: 6,
        duration: "2 Hours",
        price: 220,
        description:
            "Outdoor statue court visit with cafe stop and guided photo moments.",
      ),

      PlanModel(
        title: "Golden Dynasty Trail",
        halls: 10,
        duration: "Half Day",
        price: 400,
        description:
            "Royal family highlights including mummies, jewelry and golden masks.",
      ),

      PlanModel(
        title: "Royal Statues Tour",
        halls: 12,
        duration: "Half Day",
        price: 450,
        description:
            "Guided visit through monumental statue halls with a short break.",
      ),

      PlanModel(
        title: "Egyptian Civilizations Route",
        halls: 18,
        duration: "Full Day",
        price: 650,
        description:
            "Journey across ancient Egyptian civilizations from Old to New Kingdom.",
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: const Color(0xFFD4AF37),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Visit Plans",
          style: TextStyle(
            color: Color(0xFFD4AF37),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),

        itemCount: plans.length,

        itemBuilder: (context, index) {
          final plan = plans[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 20),

            child: PlanCard(plan: plan),
          );
        },
      ),
    );
  }
}
