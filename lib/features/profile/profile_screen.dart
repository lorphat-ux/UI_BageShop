import 'package:flutter/material.dart';

import '../../core/constants/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                'My Profile',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              // ── Avatar ─────────────────────────
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade200,
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: Colors.grey,
                    ),
                  ),
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: const Icon(Icons.edit, size: 16, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'User Name',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.email_outlined, size: 14, color: Colors.grey),
                  SizedBox(width: 4),
                  Text(
                    'emailwhatever@gmail.com',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(height: 1),
              _SectionHeader(label: 'Personal Information'),
              _ProfileTile(
                label: 'Name',
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.nameModifier),
              ),
              const Divider(height: 1, indent: 16),
              _ProfileTile(
                label: 'Email address',
                onTap: () => Navigator.pushNamed(context, AppRoutes.emailAuth),
              ),
              const Divider(height: 1),
              _SectionHeader(label: 'security'),
              _ProfileTile(
                label: 'Change password',
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.userPassword),
              ),
              const Divider(height: 1),
              _SectionHeader(label: 'Help and support'),
              _ProfileTile(
                label: 'About B-B',
                onTap: () => Navigator.pushNamed(context, AppRoutes.about),
              ),
              const Divider(height: 1, indent: 16),
              _ProfileTile(
                label: 'Give feedback',
                onTap: () => Navigator.pushNamed(context, AppRoutes.feedback),
              ),
              const Divider(height: 1),
              const SizedBox(height: 20),
              // ── Sign out ───────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.logout, color: Colors.red, size: 20),
                    label: const Text(
                      'Sign out',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade200,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () => Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.login,
                      (_) => false,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          label,
          style: const TextStyle(color: Colors.grey, fontSize: 13),
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _ProfileTile({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text(label, style: const TextStyle(fontSize: 15)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    );
  }
}
