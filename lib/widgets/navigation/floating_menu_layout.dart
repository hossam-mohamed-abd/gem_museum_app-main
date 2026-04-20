import 'package:flutter/material.dart';
import 'package:gem_museum_app/models/menu_item_model.dart';
import 'floating_menu_item.dart';
import 'floating_menu_close_button.dart';

class FloatingMenuLayout extends StatelessWidget {
  final List<MenuItemModel> items;
  final Function(MenuItemModel item) onItemTap;
  final VoidCallback onClose;

  const FloatingMenuLayout({
    super.key,
    required this.items,
    required this.onItemTap,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final topSingle = items[0];
    final topRow = items.sublist(1, 3);
    final bottomRow = items.sublist(3, 5);
    final bottomSingle = items[5];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingMenuItem(
          title: topSingle.title,
          icon: topSingle.icon,
          small: true,
          onTap: () => onItemTap(topSingle),
        ),

        const SizedBox(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FloatingMenuItem(
              title: topRow[0].title,
              icon: topRow[0].icon,
              onTap: () => onItemTap(topRow[0]),
            ),

            FloatingMenuItem(
              title: topRow[1].title,
              icon: topRow[1].icon,
              onTap: () => onItemTap(topRow[1]),
            ),
          ],
        ),

        const SizedBox(height: 26),

        GestureDetector(onTap: onClose, child: const FloatingMenuCloseButton()),

        const SizedBox(height: 26),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FloatingMenuItem(
              title: bottomRow[0].title,
              icon: bottomRow[0].icon,
              onTap: () => onItemTap(bottomRow[0]),
            ),

            FloatingMenuItem(
              title: bottomRow[1].title,
              icon: bottomRow[1].icon,
              onTap: () => onItemTap(bottomRow[1]),
            ),
          ],
        ),

        const SizedBox(height: 30),

        FloatingMenuItem(
          title: bottomSingle.title,
          icon: bottomSingle.icon,
          small: true,
          onTap: () => onItemTap(bottomSingle),
        ),
      ],
    );
  }
}
