import 'package:flutter/material.dart';

class TicketCounter extends StatelessWidget {
  final String title;
  final String subtitle;
  final int price;
  final int count;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const TicketCounter({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.count,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(10),
      ),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: const Color(0xFFD4AF37),
              borderRadius: BorderRadius.circular(8),
            ),

            child: const Icon(Icons.person, color: Colors.black, size: 20),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  "$price EGP",
                  style: const TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
          ),

          Row(
            children: [
              _CounterButton(icon: Icons.remove, onTap: onRemove),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  count.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),

              _CounterButton(icon: Icons.add, onTap: onAdd),
            ],
          ),
        ],
      ),
    );
  }
}

class _CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CounterButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: 32,
        height: 32,

        decoration: BoxDecoration(
          color: const Color(0xFFD4AF37),
          borderRadius: BorderRadius.circular(6),
        ),

        child: Icon(icon, color: Colors.black, size: 18),
      ),
    );
  }
}
