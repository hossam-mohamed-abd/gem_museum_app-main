import 'package:flutter/material.dart';
import '../../../controllers/donation_controller.dart';

class DonateInfoStep extends StatelessWidget {
  final DonationController controller;

  const DonateInfoStep({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// NAME FIELD
        TextFormField(
          style: const TextStyle(color: Colors.white),

          controller: controller.nameController,
          onChanged: controller.setName,

          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return "Name is required";
            }

            return null;
          },

          decoration: const InputDecoration(
            labelText: "Full Name",
            labelStyle: TextStyle(color: Colors.white70),

            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white30),
            ),

            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFD4AF37)),
            ),
          ),
        ),

        const SizedBox(height: 16),

        /// EMAIL FIELD
        TextFormField(
          style: const TextStyle(color: Colors.white),

          keyboardType: TextInputType.emailAddress,

          controller: controller.emailController,
          onChanged: controller.setEmail,

          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return "Email is required";
            }

            if (!value.contains("@")) {
              return "Enter a valid email";
            }

            return null;
          },

          decoration: const InputDecoration(
            labelText: "Email",
            labelStyle: TextStyle(color: Colors.white70),

            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white30),
            ),

            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFD4AF37)),
            ),
          ),
        ),

        const SizedBox(height: 16),

        /// MESSAGE FIELD
        TextField(
          style: const TextStyle(color: Colors.white),

          controller: controller.messageController,
          onChanged: controller.setMessage,

          maxLines: 1,

          decoration: const InputDecoration(
            labelText: "Message (Optional)",
            labelStyle: TextStyle(color: Colors.white70),

            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white30),
            ),

            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFD4AF37)),
            ),
          ),
        ),
      ],
    );
  }
}
