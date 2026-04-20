import 'package:flutter/material.dart';
import 'package:gem_museum_app/models/plan_model.dart';

class PlanInfoCard extends StatelessWidget {

  final PlanModel plan;

  const PlanInfoCard({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        children: [

          const Icon(
            Icons.account_balance,
            color: Color(0xFFD4AF37),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  plan.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  "${plan.halls} halls • ${plan.duration}",
                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),

              ],
            ),
          ),

          Text(
            "${plan.price} EGP",
            style: const TextStyle(
              color: Color(0xFFD4AF37),
              fontWeight: FontWeight.bold,
            ),
          ),

        ],
      ),
    );
  }
}