import 'package:flutter/material.dart';

class ProfileMenuItem extends StatelessWidget {
  final IconData? icon;
  final String title;
  final bool isLogout;
  final VoidCallback? onTap;

  const ProfileMenuItem({
    super.key,
    this.icon,
    required this.title,
    this.isLogout = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (isLogout) {
      return Center(
        child: Container(
          width: 180,
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(16),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),

            /// هنا بقى بدل navigation الثابت
            onTap: onTap,

            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),

              child: Center(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
      ),

      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFD4AF37)),

        title: Text(title, style: const TextStyle(color: Colors.white)),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.white38,
        ),

        /// نفس الفكرة هنا
        onTap: onTap,
      ),
    );
  }
}
