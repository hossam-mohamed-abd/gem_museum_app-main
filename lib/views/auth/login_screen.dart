import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/views/auth/widgets/login_form.dart';
import 'package:gem_museum_app/widgets/layout/main_layout.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool obscurePassword = true;
  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      FocusManager.instance.primaryFocus?.unfocus();
    });

    emailFocus.addListener(() {
      setState(() {});
    });

    passwordFocus.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    emailFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentRoute: AppRoutes.login,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Stack(
            children: [
              /// Background Image
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/museum_bg.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              /// Dark Overlay
              Container(color: Colors.black.withOpacity(.45)),

              /// Center Glass Card
              Align(
                alignment: Alignment.center,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: const LoginForm(),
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
