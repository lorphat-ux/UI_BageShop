import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/widgets/rounded_button.dart';

// ── Onboarding 1 ──────────────────────────────
class Onboarding1Screen extends StatelessWidget {
  const Onboarding1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return _OnboardingLayout(
      imageWidget: _BagCircleImage(),
      title: 'All your favorite bags',
      subtitle: 'Order your favorite bags with good quality,\nspecial price, and near to you.',
      primaryLabel: 'Continue',
      onPrimary: () => Navigator.pushNamed(context, AppRoutes.onboarding2),
      onSignIn: () => Navigator.pushNamed(context, AppRoutes.login),
    );
  }
}

// ── Onboarding 2 ──────────────────────────────
class Onboarding2Screen extends StatelessWidget {
  const Onboarding2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return _OnboardingLayout(
      imageWidget: _DeliveryCircleImage(),
      title: 'Get delivery at your doorstep',
      subtitle:
          'Bring your items with perfect encapsulate,\ntimely, and security.',
      primaryLabel: 'Get Started',
      onPrimary: () => Navigator.pushNamed(context, AppRoutes.login),
      onSignIn: () => Navigator.pushNamed(context, AppRoutes.login),
    );
  }
}

// ── Shared Layout ─────────────────────────────
class _OnboardingLayout extends StatelessWidget {
  final Widget imageWidget;
  final String title;
  final String subtitle;
  final String primaryLabel;
  final VoidCallback onPrimary;
  final VoidCallback onSignIn;

  const _OnboardingLayout({
    required this.imageWidget,
    required this.title,
    required this.subtitle,
    required this.primaryLabel,
    required this.onPrimary,
    required this.onSignIn,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'B',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber.shade700,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    '—',
                    style: TextStyle(fontSize: 20, color: Colors.grey),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'B',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber.shade700,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Expanded(child: Center(child: imageWidget)),
              const SizedBox(height: 28),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 28),
              RoundedButton(label: primaryLabel, onTap: onPrimary),
              const SizedBox(height: 12),
              RoundedButton(
                label: 'Sign in',
                onTap: onSignIn,
                color: const Color(0xFFE8EFFF),
                textColor: kPrimary,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Image Widgets ─────────────────────────────
class _BagCircleImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      height: 240,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey.shade100,
      ),
      child: const Icon(
        Icons.shopping_bag_outlined,
        size: 100,
        color: Colors.grey,
      ),
    );
  }
}

class _DeliveryCircleImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      height: 240,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.orange.shade50,
      ),
      child: const Icon(Icons.delivery_dining, size: 100, color: Colors.orange),
    );
  }
}
