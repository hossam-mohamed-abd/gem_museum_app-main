import 'package:flutter/material.dart';

class HomeContentContainer extends StatelessWidget {
  final List<Widget> children;

  const HomeContentContainer({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 29),
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),

      decoration: BoxDecoration(
        color: const Color(0xFF0E0E0E),
        borderRadius: BorderRadius.circular(30),
      ),

      child: Column(
        children: children
            .map(
              (child) => Padding(
                padding: const EdgeInsets.only(bottom: 32),
                child: child,
              ),
            )
            .toList(),
      ),
    );
  }
}
