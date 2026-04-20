import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/widgets/layout/main_layout.dart';
import 'widgets/register_form.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: AppRoutes.register,
      child: Scaffold(
        resizeToAvoidBottomInset: true,

        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },

          child: Stack(
            children: [
              /// Background
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/museum_bg.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              /// Dark overlay
              Container(color: Colors.black.withAlpha((0.45 * 255).toInt())),

              /// Glass Card
              Align(
                alignment: Alignment.center,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: const RegisterForm(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
