import 'package:flutter/material.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildParticles(Size size) {
    return IgnorePointer(
      child: Stack(
        children: List.generate(
          20,
          (index) => Positioned(
            left: (index * 17.0) % size.width,
            top: (index * 37.0) % size.height,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xFFD6B36A),
                shape: BoxShape.circle,
              ),
              child: SizedBox(width: 2, height: 2),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                "assets/images/splash_bg.png",
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
              ),
            ),

            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF050505),
                      Color(0x44000000),
                      Color(0xFF050505),
                    ],
                  ),
                ),
              ),
            ),

            const Align(
              alignment: Alignment.center,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [Color(0x66D6B36A), Colors.transparent],
                    radius: 0.7,
                  ),
                ),
                child: SizedBox(height: 420, width: 420),
              ),
            ),

            _buildParticles(size),

            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 40),

                  Image.asset(
                    "assets/images/logo_of_the_grand_egyptian_museum.png",
                    width: 170,
                    filterQuality: FilterQuality.high,
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "GRAND EGYPTIAN MUSEUM",
                    style: TextStyle(
                      color: Color(0xFFC9A45C),
                      fontSize: 16,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const Spacer(),

                  Image.asset(
                    "assets/images/splash_bg.png",
                    height: 340,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                  ),

                  const Spacer(),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    child: Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(40),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(40),
                        splashColor: const Color(0x66E7C37A),
                        highlightColor: Colors.transparent,
                        onTap: () {
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.home,
                          );
                        },
                        child: Ink(
                          height: 58,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFE7C37A),
                                Color(0xFFC9A45C),
                                Color(0xFF9E7A3B),
                              ],
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x99000000),
                                blurRadius: 12,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Text(
                              "START",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
