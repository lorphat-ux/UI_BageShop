import 'package:flutter/material.dart';

import '../../core/constants/app_routes.dart';
import '../../core/widgets/rounded_button.dart';

class CongratsScreen extends StatelessWidget {
  final bool isLogin;

  const CongratsScreen({super.key, required this.isLogin});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.pink.shade100, Colors.purple.shade100],
                  ),
                ),
                child: const Center(
                  child: Text('🎉', style: TextStyle(fontSize: 72)),
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'Congratulation!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                isLogin
                    ? 'Your account login successfully now\nenjoy beauty bags shop with us!'
                    : 'Your account created successfully now\nenjoy beauty bags shop with us!',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 32),
              RoundedButton(
                label: "Let's go!",
                onTap: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.home,
                  (_) => false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
