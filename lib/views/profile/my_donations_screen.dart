import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/donation_model.dart';
import '../profile/widgets/donation_card.dart';

class MyDonationsScreen extends StatelessWidget {
  const MyDonationsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text("My Donations"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: StreamBuilder<QuerySnapshot>(

        stream: FirebaseFirestore.instance
            .collection("users")
            .doc(user!.uid)
            .collection("donations")
            .orderBy("date", descending: true)
            .snapshots(),

        builder: (context, snapshot) {

          /// Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFD4AF37),
              ),
            );
          }

          /// No Donations
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No donations yet",
                style: TextStyle(color: Colors.white70),
              ),
            );
          }

          final donations = snapshot.data!.docs;

          /// Donations List
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: donations.length,

            itemBuilder: (context, index) {

              final doc = donations[index];

              final donation = DonationModel.fromMap(
                doc.data() as Map<String, dynamic>,
                doc.id,
              );

              return DonationCard(
                id: donation.id,
                name: donation.name,
                email: donation.email,
                amount: donation.amount,
                payment: donation.paymentMethod,
                date: donation.date,
              );
            },
          );
        },
      ),
    );
  }
}