import 'dart:io';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gem_museum_app/controllers/profile_controller.dart';
import 'package:image_picker/image_picker.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProfileController.instance;
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
    } else if (user.displayName == null || user.displayName!.isEmpty) {
    } else {}

    final email = user?.email ?? "";

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(24),
      ),

      child: Column(
        children: [
          ValueListenableBuilder(
            valueListenable: controller.avatar,
            builder: (context, avatar, _) {
              return Container(
                padding: const EdgeInsets.all(4),

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFD4AF37), width: 2),
                ),

                child: CircleAvatar(
                  radius: 45,
                  backgroundImage: avatar != null
                      ? FileImage(avatar)
                      : const AssetImage("assets/images/default_avatar.png")
                            as ImageProvider,
                ),
              );
            },
          ),

          const SizedBox(height: 16),

          ValueListenableBuilder(
            valueListenable: controller.name,
            builder: (context, name, _) {
              String displayName;

              if (user == null) {
                displayName = "Guest";
              } else if (name.isEmpty) {
                displayName = "No name set";
              } else {
                displayName = name;
              }

              return Text(
                displayName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              );
            },
          ),

          if (email.isNotEmpty) ...[
            const SizedBox(height: 4),

            Text(email, style: const TextStyle(color: Colors.white54)),
          ],

          const SizedBox(height: 16),

          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFD4AF37),
              side: const BorderSide(color: Color(0xFFD4AF37)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),

            onPressed: () {
              if (user == null) {
                /// Guest pressed edit
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please login first")),
                );

                return;
              }

              showEditProfileSheet(context);
            },

            child: const Text("Edit Profile"),
          ),
        ],
      ),
    );
  }

  void showEditProfileSheet(BuildContext context) {
    final controller = ProfileController.instance;
    final nameController = TextEditingController(text: controller.name.value);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E1E1E),

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),

      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Edit Profile",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFD4AF37),
                ),
              ),

              const SizedBox(height: 20),

              ValueListenableBuilder(
                valueListenable: controller.avatar,
                builder: (context, avatar, _) {
                  return Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 45,
                        backgroundImage: avatar != null
                            ? FileImage(avatar)
                            : const AssetImage(
                                    "assets/images/default_avatar.png",
                                  )
                                  as ImageProvider,
                      ),

                      GestureDetector(
                        onTap: () async {
                          final picker = ImagePicker();

                          final picked = await picker.pickImage(
                            source: ImageSource.gallery,
                          );

                          if (picked == null) return;

                          controller.updateAvatar(File(picked.path));
                        },

                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Color(0xFFD4AF37),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            size: 18,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 20),

              TextField(
                controller: nameController,
                style: const TextStyle(color: Colors.white),

                decoration: const InputDecoration(
                  labelText: "Full Name",
                  labelStyle: TextStyle(color: Colors.white70),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,

                child: ValueListenableBuilder(
                  valueListenable: controller.isUpdating,

                  builder: (context, loading, _) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD4AF37),
                      ),

                      onPressed: loading
                          ? null
                          : () async {
                              FocusScope.of(context).unfocus();

                              final newName = nameController.text.trim();

                              if (newName.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Name cannot be empty"),
                                  ),
                                );

                                return;
                              }

                              await controller.updateName(newName);

                              if (!context.mounted) return;

                              Navigator.pop(context);
                            },

                      child: loading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.amber,
                              ),
                            )
                          : const Text(
                              "Save Changes",
                              style: TextStyle(color: Colors.black),
                            ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
