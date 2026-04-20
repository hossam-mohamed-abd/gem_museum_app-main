import 'package:flutter/material.dart';
import 'package:gem_museum_app/widgets/navigation/floating_menu_layout.dart';
import 'package:provider/provider.dart';

import 'package:gem_museum_app/controllers/home_controller.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/models/menu_item_model.dart';

class FloatingMenuOverlay extends StatefulWidget {
  final VoidCallback onClose;
  final String currentRoute;

  const FloatingMenuOverlay({
    super.key,
    required this.onClose,
    required this.currentRoute,
  });

  @override
  State<FloatingMenuOverlay> createState() => _FloatingMenuOverlayState();
}

class _FloatingMenuOverlayState extends State<FloatingMenuOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  final List<MenuItemModel> _menuItems = const [
    MenuItemModel(
      title: "Home",
      icon: Icons.home_rounded,
      route: AppRoutes.home,
    ),

    MenuItemModel(title: "Events", icon: Icons.event, route: AppRoutes.events),

    MenuItemModel(
      title: "Artifacts",
      icon: Icons.account_balance,
      route: AppRoutes.artifacts,
    ),

    MenuItemModel(title: "Learn", icon: Icons.school, route: AppRoutes.learn),

    MenuItemModel(title: "Food", icon: Icons.restaurant, route: AppRoutes.food),

    MenuItemModel(
      title: "Donate",
      icon: Icons.volunteer_activism,
      route: AppRoutes.donate,
    ),

    MenuItemModel(
      title: "Account",
      icon: Icons.person,
      route: AppRoutes.profile,
    ),
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _controller.forward();
  }

  Future<void> _closeMenu() async {
    await _controller.reverse();
    widget.onClose();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<MenuItemModel> _visibleItems() {
    return _menuItems
        .where((item) => item.route != widget.currentRoute)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final items = _visibleItems();

    if (items.length < 6) {
      return const SizedBox();
    }

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        color: const Color(0xFF000000).withValues(alpha: .70),
        child: Center(
          child: SizedBox(
            width: size.width * .9,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _staggerAnimation(
                  0,
                  FloatingMenuLayout(
                    items: items,
                    onClose: _closeMenu,
                    onItemTap: (item) async {
                      await _closeMenu();

                      context.read<HomeController>().navigate(
                        context,
                        item.route,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _staggerAnimation(int index, Widget child) {
    final animation = CurvedAnimation(
      parent: _controller,
      curve: Interval(index * .1, 1, curve: Curves.easeOutBack),
    );

    final slide = Tween<Offset>(
      begin: const Offset(0, .8),
      end: Offset.zero,
    ).animate(animation);

    return SlideTransition(
      position: slide,
      child: ScaleTransition(
        scale: animation,
        child: FadeTransition(opacity: animation, child: child),
      ),
    );
  }
}
