import 'package:flutter/material.dart';

class FloatingMenuButton extends StatelessWidget {
  final VoidCallback onPressed;

  const FloatingMenuButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 65,
        width: 65,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFF4CC), Color(0xFFEBBD26), Color(0xFFB8962E)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFD4AF37).withAlpha(120),
              blurRadius: 18,
              spreadRadius: 2,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Icon(
          Icons.grid_view_rounded,
          color: Colors.black,
          size: 28,
        ),
      ),
    );
  }
}
