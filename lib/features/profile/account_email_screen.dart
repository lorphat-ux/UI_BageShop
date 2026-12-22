import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/rounded_button.dart';

class AccountEmailScreen extends StatelessWidget {
  const AccountEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          'Account email',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Email', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            AppTextField(hint: 'emailwhatever@gmail.com'),
            SizedBox(height: 20),
            Text('New email', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            AppTextField(hint: 'New email'),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: RoundedButton(
          label: 'Modified',
          onTap: () => Navigator.pushNamed(context, AppRoutes.verifyChange),
          color: const Color(0xFFEEEEFF),
          textColor: kPrimary,
        ),
      ),
    );
  }
}
