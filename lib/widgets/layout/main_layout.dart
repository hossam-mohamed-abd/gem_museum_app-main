import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/home_controller.dart';
import '../navigation/floating_menu_button.dart';
import '../navigation/floating_menu_overlay.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final String currentRoute;

  const MainLayout({
    super.key,
    required this.child,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [
          /// SCREEN CONTENT
          child,

          /// MENU SYSTEM
          Consumer<HomeController>(
            builder: (context, controller, _) {
              return Stack(
                children: [
                  /// Overlay
                  if (controller.menuOpen)
                    FloatingMenuOverlay(
                      onClose: controller.toggleMenu,
                      currentRoute: currentRoute,
                    ),

                  /// Button
                  if (!controller.menuOpen)
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 35),
                        child: FloatingMenuButton(
                          onPressed: controller.toggleMenu,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
