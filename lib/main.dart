import 'package:flutter/material.dart';

import 'core/constants/app_routes.dart';

// ── Auth
import 'features/auth/login_screen.dart';
import 'features/auth/signup_screen.dart';
import 'features/auth/verify_email_screen.dart';
import 'features/auth/congrats_screen.dart';

// ── Onboarding & Splash
import 'features/splash/splash_screen.dart';
import 'features/onboarding/onboarding_screen.dart';

// ── Main shell + tabs
import 'features/shell/main_shell.dart';

// ── Feature screens
import 'features/product/product_detail_screen.dart';
import 'features/cart/confirm_order_screen.dart';
import 'features/location/location_screen.dart';
import 'features/loading/loading_screen.dart';

// ── Profile sub-screens
import 'features/profile/about_screen.dart';
import 'features/profile/feedback_screen.dart';
import 'features/profile/email_auth_screen.dart';
import 'features/profile/name_modifier_screen.dart';
import 'features/profile/user_password_screen.dart';
import 'features/profile/account_email_screen.dart';

void main() => runApp(const BageApp());

class BageApp extends StatelessWidget {
  const BageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beauty Bags',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6B8EE8)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.onboarding1: (_) => const Onboarding1Screen(),
        AppRoutes.onboarding2: (_) => const Onboarding2Screen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.signup: (_) => const SignUpScreen(),
        AppRoutes.verify: (_) => const VerifyEmailScreen(),
        AppRoutes.verifyChange: (_) => const VerifyEmailScreen(isChange: true),
        AppRoutes.congratsRegister: (_) => const CongratsScreen(isLogin: false),
        AppRoutes.congratsLogin: (_) => const CongratsScreen(isLogin: true),
        AppRoutes.home: (_) => const MainShell(),
        AppRoutes.productDetail: (_) => const ProductDetailScreen(),
        AppRoutes.confirmOrder: (_) => const ConfirmOrderScreen(),
        AppRoutes.location: (_) => const LocationScreen(),
        AppRoutes.about: (_) => const AboutScreen(),
        AppRoutes.feedback: (_) => const FeedbackScreen(),
        AppRoutes.emailAuth: (_) => const EmailAuthScreen(),
        AppRoutes.nameModifier: (_) => const NameModifierScreen(),
        AppRoutes.userPassword: (_) => const UserPasswordScreen(),
        AppRoutes.accountEmail: (_) => const AccountEmailScreen(),
        AppRoutes.loading: (_) => const LoadingScreen(),
      },
    );
  }
}
