import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/booking_model.dart';

class BookingController extends ChangeNotifier {
  /// FIREBASE
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// TICKETS
  int adult = 0;
  int child = 0;
  int student = 0;

  final int adultPrice = 450;
  final int childPrice = 180;
  final int studentPrice = 315;

  /// BOOKINGS LIST
  List<BookingModel> bookings = [];

  bool isLoading = false;

  /// -----------------------
  /// TICKETS

  void addAdult() {
    adult++;
    notifyListeners();
  }

  void removeAdult() {
    if (adult > 0) {
      adult--;
      notifyListeners();
    }
  }

  void addChild() {
    child++;
    notifyListeners();
  }

  void removeChild() {
    if (child > 0) {
      child--;
      notifyListeners();
    }
  }

  void addStudent() {
    student++;
    notifyListeners();
  }

  void removeStudent() {
    if (student > 0) {
      student--;
      notifyListeners();
    }
  }

  /// -----------------------
  /// TOTAL

  int get subtotal {
    return adult * adultPrice + child * childPrice + student * studentPrice;
  }

  bool get hasTickets {
    return adult > 0 || child > 0 || student > 0;
  }

  /// -----------------------
  /// SAVE BOOKING

  Future<void> saveBooking({
    required String planName,
    required String visitDate,
    required String visitTime,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final booking = BookingModel(
      id: "",
      userId: user.uid,
      userEmail: user.email ?? "",
      planName: planName,
      adult: adult,
      child: child,
      student: student,
      visitDate: visitDate,
      visitTime: visitTime,
      total: subtotal,
      createdAt: DateTime.now(),
    );

    await _firestore
        .collection("users")
        .doc(user.uid)
        .collection("bookings")
        .add(booking.toMap());

    resetTickets();

    await loadBookings();
  }

  /// -----------------------
  /// LOAD BOOKINGS

  Future<void> loadBookings({bool isAdmin = false}) async {
    final user = _auth.currentUser;
    if (user == null) return;

    isLoading = true;
    notifyListeners();

    QuerySnapshot snapshot;

    if (isAdmin) {
      /// ADMIN → load all users bookings
      snapshot = await _firestore.collectionGroup("bookings").get();
    } else {
      /// USER → load his bookings
      snapshot = await _firestore
          .collection("users")
          .doc(user.uid)
          .collection("bookings")
          .orderBy("createdAt", descending: true)
          .get();
    }

    bookings = snapshot.docs
        .map(
          (doc) =>
              BookingModel.fromMap(doc.data() as Map<String, dynamic>, doc.id),
        )
        .toList();

    bookings.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    isLoading = false;
    notifyListeners();
  }

  /// -----------------------
  /// DELETE BOOKING

  Future<void> deleteBooking(BookingModel booking) async {
    /// remove locally
    bookings.removeWhere((b) => b.id == booking.id);
    notifyListeners();

    /// delete from firebase
    if (booking.userId.isEmpty) return;

    await _firestore
        .collection("users")
        .doc(booking.userId)
        .collection("bookings")
        .doc(booking.id)
        .delete();
  }

  /// -----------------------
  /// RESET

  void resetTickets() {
    adult = 0;
    child = 0;
    student = 0;
    notifyListeners();
  }
}
