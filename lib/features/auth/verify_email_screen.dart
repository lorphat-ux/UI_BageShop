import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/widgets/rounded_button.dart';

class VerifyEmailScreen extends StatefulWidget {
  final bool isChange;

  const VerifyEmailScreen({super.key, this.isChange = false});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final List<String> _digits = ['', '', '', ''];
  int _focus = 0;

  void _tap(String v) {
    if (_focus < 4) {
      setState(() {
        _digits[_focus] = v;
        if (_focus < 3) _focus++;
      });
    }
  }

  void _delete() {
    setState(() {
      if (_digits[_focus].isEmpty && _focus > 0) _focus--;
      _digits[_focus] = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Verification email',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Please enter the code that sent to email',
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Whatever@gmail.com',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 28),
                    // OTP boxes
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        4,
                        (i) => Container(
                          width: 56,
                          height: 56,
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            color: kGrey,
                            borderRadius: BorderRadius.circular(10),
                            border: i == _focus
                                ? Border.all(color: kPrimary, width: 2)
                                : null,
                          ),
                          child: Center(
                            child: Text(
                              _digits[i],
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "If you don't recieve a code ! ",
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: const Text(
                            'Resend',
                            style: TextStyle(
                              color: kPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    RoundedButton(
                      label: 'Continue',
                      onTap: () {
                        if (widget.isChange) {
                          Navigator.pushNamed(context, AppRoutes.loading);
                        } else {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.congratsRegister,
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
            _NumPad(onDigit: _tap, onDelete: _delete),
          ],
        ),
      ),
    );
  }
}

// ── Custom numeric pad ────────────────────────
class _NumPad extends StatelessWidget {
  final void Function(String) onDigit;
  final VoidCallback onDelete;

  const _NumPad({required this.onDigit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['.', '0', '<'],
    ];
    return Container(
      color: const Color(0xFFF5F5F5),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: keys.map((row) {
          return Row(
            children: row.map((k) {
              return Expanded(
                child: InkWell(
                  onTap: () => k == '<' ? onDelete() : onDigit(k),
                  child: Container(
                    height: 64,
                    alignment: Alignment.center,
                    child: k == '<'
                        ? const Icon(Icons.backspace_outlined, size: 22)
                        : Text(
                            k,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                  ),
                ),
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}
