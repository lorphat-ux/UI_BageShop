import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/rounded_button.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  bool _searching = false;
  final _ctrl = TextEditingController();
  String _selected = 'Home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: _searching
            ? _SearchView(
                ctrl: _ctrl,
                onCancel: () => setState(() => _searching = false),
              )
            : _MapView(
                onSearchTap: () => setState(() => _searching = true),
                selected: _selected,
                onSelect: (s) => setState(() => _selected = s),
                onConfirm: () => Navigator.pop(context),
              ),
      ),
    );
  }
}

// ── Search view ───────────────────────────────
class _SearchView extends StatelessWidget {
  final TextEditingController ctrl;
  final VoidCallback onCancel;

  const _SearchView({required this.ctrl, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: ctrl,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'I',
                    prefixIcon: const Icon(Icons.search, size: 18),
                    filled: true,
                    fillColor: kGrey,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: onCancel,
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
        Expanded(child: Container(color: const Color(0xFFF5F5F5))),
      ],
    );
  }
}

// ── Map view ──────────────────────────────────
class _MapView extends StatelessWidget {
  final VoidCallback onSearchTap;
  final String selected;
  final void Function(String) onSelect;
  final VoidCallback onConfirm;

  const _MapView({
    required this.onSearchTap,
    required this.selected,
    required this.onSelect,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          leading: const BackButton(),
          title: const Text(
            'Location',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        // fake map
        Container(
          height: 200,
          color: const Color(0xFFE8F0E8),
          child: Stack(
            children: [
              const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Phnöm',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Penh',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Positioned(
                top: 10,
                left: 10,
                child: Text(
                  'Khan Toul\nKork',
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ),
              GestureDetector(
                onTap: onSearchTap,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search, size: 16, color: Colors.grey),
                        SizedBox(width: 4),
                        Text('Search', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Detail address',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.my_location, size: 18, color: Colors.grey),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.location_on, color: Colors.red, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Phnom Penh, Street 70',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Phnom Penh, the capital of Cambodia, is a vibrant city located at the junction of the Mekong and Tonlé Sap rivers.',
                            style: TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                          const SizedBox(height: 6),
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(color: kPrimary),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'Change',
                                style: TextStyle(color: kPrimary, fontSize: 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Save address as',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 10),
                Row(
                  children: ['Home', 'Office', 'School'].map((s) {
                    final sel = s == selected;
                    return GestureDetector(
                      onTap: () => onSelect(s),
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: sel ? kPrimary : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: sel ? kPrimary : Colors.grey.shade300,
                          ),
                        ),
                        child: Text(
                          s,
                          style: TextStyle(
                            color: sel ? Colors.white : Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                RoundedButton(label: 'Confirmation', onTap: onConfirm),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
