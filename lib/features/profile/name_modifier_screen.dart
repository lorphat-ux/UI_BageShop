import 'package:flutter/material.dart';

import '../../core/constants/app_routes.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/rounded_button.dart';

class NameModifierScreen extends StatelessWidget {
  const NameModifierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          'Name Modifier',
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
            Text('Name', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            AppTextField(hint: 'Veasna Seakmeng'),
            SizedBox(height: 20),
            Text('New Name', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            AppTextField(hint: 'Username'),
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
