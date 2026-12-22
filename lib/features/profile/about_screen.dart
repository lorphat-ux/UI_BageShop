import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          'About us',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Text(
          '''Beauty Bags shop is a modern, customer-focused retail store dedicated to offering high-quality, stylish, and functional bags for every occasion. We take pride in being a one-stop destination where customers can find a wide range of products that suit their lifestyle—whether for school, work, travel, or everyday use.

Our Products
Our shop offers a diverse selection of items, including:
• Fashion handbags for casual and formal wear
• Backpacks for students, travelers, and professionals
• Travel bags & suitcases in various sizes and designs
• Laptop and office bags with strong protection and stylish looks
• Tote bags, sling bags, and crossbody bags for daily convenience
• Wallets, purses, and small accessories
• Special-purpose bags such as sports bags, baby bags, and anti-theft bags

We carefully choose each product to ensure quality, durability, and style so customers receive items that last.

What Makes Our Shop Different
Our shop is built around a simple idea: provide great products with great service.
We focus on:
• High-quality materials and long-lasting craftsmanship
• Affordable prices suitable for different budgets
• Trendy designs that follow the latest fashion updates
• Friendly customer service to help customers''',
          style: TextStyle(fontSize: 13, height: 1.6),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Center(
            child: Text(
              'go back',
              style: TextStyle(color: kPrimary, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}
