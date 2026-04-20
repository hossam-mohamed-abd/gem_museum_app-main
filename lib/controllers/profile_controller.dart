import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileController {
  static final ProfileController instance = ProfileController._internal();

  factory ProfileController() {
    return instance;
  }

  ProfileController._internal();

  ValueNotifier<String> name = ValueNotifier("");

  ValueNotifier<File?> avatar = ValueNotifier(null);
  ValueNotifier<bool> isUpdating = ValueNotifier(false);

  /// تحميل بيانات اليوزرر من Firebase
  void loadUser() {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      name.value = user.displayName ?? "User";
    }
  }

  /// تحديث الاسم في Firebase
  Future<void> updateName(String newName) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    if (newName.trim().isEmpty) return;

    if (isUpdating.value) return;

    isUpdating.value = true;

    try {
      await user.updateDisplayName(newName.trim());

      name.value = newName.trim();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isUpdating.value = false;
    }
  }

  void updateAvatar(File file) {
    avatar.value = file;
  }
}
