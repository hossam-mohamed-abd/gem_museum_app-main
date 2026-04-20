import 'package:flutter/material.dart';
import 'package:gem_museum_app/views/plans/my_bookings_screen.dart';
import 'package:gem_museum_app/views/profile/my_donations_screen.dart';
import 'package:provider/provider.dart';
import 'package:gem_museum_app/controllers/auth_controller.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/widgets/layout/main_layout.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_menu_item.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();

    return MainLayout(
      currentRoute: AppRoutes.profile,
      child: Scaffold(
        backgroundColor: Colors.black,

        appBar: AppBar(
          title: const Text("Profile"),
          centerTitle: true,
          backgroundColor: Colors.black,
          foregroundColor: const Color(0xFFD4AF37),
          elevation: 0,
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            children: [
              const SizedBox(height: 20),

              const ProfileHeader(),

              const SizedBox(height: 28),

              /// ADMIN ONLY
              if (auth.isAdmin) ...[
                ProfileMenuItem(
                  icon: Icons.event,
                  title: "My Bookings",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MyBookingsScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 12),

                ProfileMenuItem(
                  icon: Icons.volunteer_activism,
                  title: "My Donations",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MyDonationsScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),
              ],

              /// LOGIN / LOGOUT
              ProfileMenuItem(
                icon: auth.isLoggedIn ? Icons.logout : Icons.login,
                title: auth.isLoggedIn ? "Logout" : "Login",
                isLogout: auth.isLoggedIn,

                onTap: () async {
                  if (auth.isLoggedIn) {
                    /// Logout
                    await context.read<AuthController>().logout();

                    if (!context.mounted) return;

                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.home,
                      (route) => false,
                    );
                  } else {
                    /// Go to Login
                    Navigator.pushNamed(context, AppRoutes.login);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
