import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_card.dart';
import '../../routes/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 28),
              const Icon(Icons.location_on_rounded, size: 54, color: AppColors.primary),
              const SizedBox(height: 10),
              Text(
                "Welcome to Joypurhat",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text("Login to continue", style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
              const SizedBox(height: 22),
              AppCard(
                child: Column(
                  children: [
                    const _AppTextField(hint: "Phone Number", icon: Icons.phone_rounded, keyboardType: TextInputType.phone),
                    const SizedBox(height: 12),
                    const _AppTextField(hint: "Password", icon: Icons.lock_rounded, obscureText: true),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
                        child: const Text("Login"),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextButton(onPressed: () {}, child: const Text("Forgot Password?")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppTextField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool obscureText;
  final TextInputType? keyboardType;

  const _AppTextField({
    required this.hint,
    required this.icon,
    this.obscureText = false,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF7FAFC),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      ),
    );
  }
}