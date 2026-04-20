import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DonationCard extends StatelessWidget {

  final String id;
  final String name;
  final String email;
  final int amount;
  final String payment;
  final DateTime date;

  const DonationCard({
    super.key,
    required this.id,
    required this.name,
    required this.email,
    required this.amount,
    required this.payment,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {

    final formattedDate = DateFormat("dd MMM yyyy").format(date);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// HEADER
          const Row(
            children: [
              Icon(Icons.volunteer_activism, color: Color(0xFFD4AF37)),
              SizedBox(width: 8),
              Text(
                "Donation",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// NAME
          Text(
            "Name: $name",
            style: const TextStyle(color: Colors.white70),
          ),

          /// EMAIL
          Text(
            "Email: $email",
            style: const TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 6),

          /// AMOUNT
          Text(
            "Amount: $amount EGP",
            style: const TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.bold,
            ),
          ),

          /// PAYMENT
          Text(
            "Payment: $payment",
            style: const TextStyle(color: Colors.white70),
          ),

          /// DATE
          Text(
            "Date: $formattedDate",
            style: const TextStyle(color: Colors.white54),
          ),

          const SizedBox(height: 12),

          /// DELETE BUTTON
          Align(
            alignment: Alignment.centerRight,

            child: IconButton(
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.redAccent,
              ),

              onPressed: () async {

                final user = FirebaseAuth.instance.currentUser;

                if (user == null) return;

                await FirebaseFirestore.instance
                    .collection("users")
                    .doc(user.uid)
                    .collection("donations")
                    .doc(id)
                    .delete();
              },
            ),
          ),
        ],
      ),
    );
  }
}