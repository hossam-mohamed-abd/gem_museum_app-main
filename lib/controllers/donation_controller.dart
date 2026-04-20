import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/donation_model.dart';

class DonationController extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();

  /// -----------------------
  /// STEPPER STATE

  int currentStep = 0;

  void nextStep() {
    if (currentStep < 3) {
      currentStep++;
      notifyListeners();
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
      notifyListeners();
    }
  }

  /// -----------------------
  /// FORM DATA

  String name = "";
  String email = "";
  String message = "";

  int amount = 100;

  String paymentMethod = "Mobile Cash";

  bool isSubmitting = false;

  /// -----------------------
  /// FORM SETTERS

  void setName(String value) {
    name = value;
  }

  void setEmail(String value) {
    email = value;
  }

  void setMessage(String value) {
    message = value;
  }

  void setAmount(int value) {
    amount = value;
    notifyListeners();
  }

  void setPayment(String value) {
    paymentMethod = value;
    notifyListeners();
  }

  /// -----------------------
  /// SAVE DONATION

  Future<void> saveDonation() async {
    if (isSubmitting) return;

    final user = _auth.currentUser;
    if (user == null) return;

    try {
      isSubmitting = true;
      notifyListeners();

      final donation = DonationModel(
        id: "",
        name: name,
        email: email,
        message: message,
        amount: amount,
        paymentMethod: paymentMethod,
        date: DateTime.now(),
      );

      await _firestore
          .collection("users")
          .doc(user.uid)
          .collection("donations")
          .add(donation.toMap());

      /// Reset form بعد الحفظ
      resetForm();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  void resetForm() {
    nameController.clear();
    emailController.clear();
    messageController.clear();

    name = "";
    email = "";
    message = "";

    amount = 100;
    paymentMethod = "Mobile Cash";
    currentStep = 0;

    notifyListeners();
  }
}
