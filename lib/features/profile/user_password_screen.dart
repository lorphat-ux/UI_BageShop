import 'package:flutter/material.dart';

import '../../core/constants/app_routes.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/rounded_button.dart';

class UserPasswordScreen extends StatelessWidget {
  const UserPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          'User Password',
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
            Text('Password', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            AppTextField(hint: 'Old password', password: true),
            SizedBox(height: 18),
            Text('New password', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            AppTextField(hint: 'New password', password: true),
            SizedBox(height: 18),
            Text('Confirmation', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            AppTextField(hint: 'Confirm new password', password: true),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: RoundedButton(
          label: 'Specified',
          onTap: () => Navigator.pushNamed(context, AppRoutes.loading),
          color: Colors.green.shade100,
          textColor: Colors.green.shade800,
        ),
      ),
    );
  }
}
