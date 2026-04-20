import 'package:flutter/material.dart';

class BookingInformation extends StatefulWidget {
  const BookingInformation({super.key});

  static final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  static String visitDateValue = "";
  static String visitTimeValue = "";

  static bool validateForm() {
    return formKey.currentState?.validate() ?? false;
  }

  static void resetForm() {
    formKey.currentState?.reset();
    visitDateValue = "";
    visitTimeValue = "";
  }

  @override
  State<BookingInformation> createState() => _BookingInformationState();
}

class _BookingInformationState extends State<BookingInformation> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final dateController = TextEditingController();
  final timeController = TextEditingController();
  final notesController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    dateController.dispose();
    timeController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Form(
        key: BookingInformation.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your Information",
              style: TextStyle(
                color: Color(0xFFD4AF37),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Divider(color: Color(0xFFD4AF37), thickness: 0.6),
            const SizedBox(height: 16),

            _buildField(
              controller: nameController,
              label: "Full Name",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter your name";
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            _buildField(
              controller: emailController,
              label: "Email",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter email";
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            _buildField(
              controller: phoneController,
              label: "Phone",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter phone";
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            TextFormField(
              controller: dateController,
              readOnly: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Select visit date";
                }
                return null;
              },
              onTap: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2030),
                );

                if (picked != null) {
                  final date = "${picked.month}/${picked.day}/${picked.year}";
                  dateController.text = date;
                  BookingInformation.visitDateValue = date;
                }
              },
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration("Visit Date", Icons.calendar_today),
            ),

            const SizedBox(height: 12),

            TextFormField(
              controller: timeController,
              readOnly: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Select visit time";
                }
                return null;
              },
              onTap: () async {
                TimeOfDay? picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );

                if (picked != null) {
                  final time = picked.format(context);
                  timeController.text = time;
                  BookingInformation.visitTimeValue = time;
                }
              },
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration("Visit Time", Icons.access_time),
            ),

            const SizedBox(height: 12),

            TextFormField(
              controller: notesController,
              maxLines: 3,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration("Notes (optional)", null),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      style: const TextStyle(color: Colors.white),
      decoration: _inputDecoration(label, null),
    );
  }

  InputDecoration _inputDecoration(String label, IconData? icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      suffixIcon: icon != null ? Icon(icon, color: Colors.white60) : null,
      filled: true,
      fillColor: const Color(0xFF2A2A2A),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    );
  }
}
