import 'package:flutter/material.dart';
import '../../../models/plan_model.dart';
import '../../../core/routes/app_routes.dart';

class PlanCard extends StatelessWidget {
  final PlanModel plan;

  const PlanCard({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.account_balance, color: Color(0xFFD4AF37), size: 32),

          const SizedBox(height: 12),

          Text(
            plan.title,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            "${plan.halls} halls included",
            style: const TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 4),

          Text(
            "Duration: ${plan.duration}",
            style: const TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 10),

          Text(
            plan.description,
            style: const TextStyle(color: Colors.white60, height: 1.4),
          ),

          const SizedBox(height: 16),

          Text(
            "Price: ${plan.price} EGP",
            style: const TextStyle(
              color: Color(0xFFD4AF37),
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            height: 45,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD4AF37),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),

              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.booking,
                  arguments: plan,
                );
              },

              child: const Text(
                "Start Tour",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
