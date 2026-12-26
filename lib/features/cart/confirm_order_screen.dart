import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/widgets/qty_control.dart';

const _bold = TextStyle(fontWeight: FontWeight.bold);
const _small = TextStyle(fontSize: 13);

// ── Confirm Order Screen ─────────────────────

class ConfirmOrderScreen extends StatefulWidget {
  const ConfirmOrderScreen({super.key});

  @override
  State<ConfirmOrderScreen> createState() => _ConfirmOrderScreenState();
}

class _ConfirmOrderScreenState extends State<ConfirmOrderScreen> {
  int _payment = 0;
  bool _ppShipping = true;

  static const _methods = ['ACLEDA Mobile', 'ABA PAY', 'Wallet Balance'];

  @override
  Widget build(BuildContext context) {
    const itemPrice = 87.99;
    final shipping = _ppShipping ? 1.25 : 2.00;
    final total = itemPrice + shipping;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          'Confirm order',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Address ──────────────────────────
            const Text('Detail address', style: _bold),
            const SizedBox(height: 8),
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.location_on, color: Colors.red, size: 18),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Phnom Penh, Street 70',
                          style: TextStyle(fontWeight: FontWeight.w600)),
                      SizedBox(height: 2),
                      Text(
                        'Phnom Penh, the capital of Cambodia, located at the junction of the Mekong and Tonlé Sap rivers.',
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const Divider(height: 24),

            // ── Product row ───────────────────────
            Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.shopping_bag,
                      size: 36, color: Colors.grey),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Pedro Bag',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 4),
                      const Text('\$87.99',
                          style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                      const SizedBox(height: 6),
                      QtyControl(qty: 1, onDec: () {}, onInc: () {}),
                    ],
                  ),
                ),
              ],
            ),

            const Divider(height: 24),

            // ── Logistics ─────────────────────────
            const Text('Choose a logistics company', style: _bold),
            const SizedBox(height: 10),
            const _LogisticsRow(),

            const Divider(height: 24),

            // ── Payment methods ───────────────────
            const Text('Payment method', style: _bold),
            const SizedBox(height: 10),

            for (int i = 0; i < _methods.length; i++)
              _PaymentOption(
                label: _methods[i],
                selected: _payment == i,
                onTap: () => setState(() => _payment = i),
              ),

            const Divider(height: 24),

            // ── Amount details ────────────────────
            const Text('Amount details', style: _bold),
            const SizedBox(height: 10),
            Row(
              children: [
                const Expanded(child: Text('Commodity total', style: _small)),
                Text('\$${itemPrice.toStringAsFixed(2)}', style: _small),
              ],
            ),
            const Divider(),
            _AmountRowCheck(
              label: 'Shipping cost in Phnom Penh',
              value: r'$1.25',
              checked: _ppShipping,
              onTap: () => setState(() => _ppShipping = true),
            ),
            _AmountRowCheck(
              label: 'Shipping cost in the Provinces',
              value: r'$2.00',
              checked: !_ppShipping,
              onTap: () => setState(() => _ppShipping = false),
            ),
            const SizedBox(height: 10),
            Text(
              'Total : \$${total.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),

      // ── Bottom bar ──────────────────────────
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '1 item   Total: \$${total.toStringAsFixed(2)}',
                  style: _bold,
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kDark,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => ConfirmPaymentDialog(
                        method: _methods[_payment]),
                  );
                },
                child: const Text('Pay now',
                    style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Payment Option ───────────────────────────

class _PaymentOption extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? Colors.green.withValues(alpha: 0.06)
              : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? Colors.green : Colors.grey.shade200,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            // logo badge
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                width: 50,
                height: 50,
                child: _LogoBadge(label: label),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight:
                        selected ? FontWeight.w600 : FontWeight.normal,
                  )),
            ),
            Icon(
              selected
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
              color: selected ? Colors.green : Colors.grey.shade400,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Logo Badge ───────────────────────────────

class _LogoBadge extends StatelessWidget {
  final String label;
  const _LogoBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    // ACLEDA
    if (label.contains('ACLEDA')) {
      return Container(
        color: const Color(0xFF1B3351),
        alignment: Alignment.center,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.account_balance, color: Color(0xFFCEA433), size: 22),
            SizedBox(height: 2),
            Text(
              'ACLEDA',
              style: TextStyle(
                color: Colors.white,
                fontSize: 7.5,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      );
    }

    // ABA PAY
    if (label.contains('ABA')) {
      return Container(
        color: const Color(0xFF03354E),
        alignment: Alignment.center,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'ABA',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
            Text(
              'PAY',
              style: TextStyle(
                color: Color(0xFF4FC3F7),
                fontSize: 8,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      );
    }

    // Wallet
    return Container(
      color: const Color(0xFFFFF8E1),
      alignment: Alignment.center,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.account_balance_wallet,
              color: Colors.orange, size: 24),
          SizedBox(height: 2),
          Text(
            'WALLET',
            style: TextStyle(
              color: Colors.orange,
              fontSize: 7.5,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Logistics Row ────────────────────────────

class _LogisticsRow extends StatelessWidget {
  const _LogisticsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.orange.shade100,
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Text('Ex',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                  fontSize: 12)),
        ),
        const SizedBox(width: 10),
        const Expanded(
            child: Text('Express fast delivery', style: _small)),
        const Icon(Icons.check_circle, color: Colors.green),
      ],
    );
  }
}

// ── Amount Row with Checkbox ─────────────────

class _AmountRowCheck extends StatelessWidget {
  final String label;
  final String value;
  final bool checked;
  final VoidCallback onTap;

  const _AmountRowCheck({
    required this.label,
    required this.value,
    required this.checked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          children: [
            Expanded(child: Text(label, style: _small)),
            Text(value, style: _small),
            const SizedBox(width: 6),
            Icon(
              checked
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
              color: checked ? Colors.green : Colors.grey,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Confirm Payment Dialog ───────────────────

class ConfirmPaymentDialog extends StatelessWidget {
  final String method;

  const ConfirmPaymentDialog({super.key, required this.method});

  @override
  Widget build(BuildContext context) {
    final shape =
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(30));

    return Dialog(
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Confirm Payment',
                style:
                    TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            Text(
              'Proceed with $method payment?',
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  shape: shape,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRoutes.congratsLogin);
                },
                child: const Text('Confirm',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF0F0F0),
                  shape: shape,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel',
                    style: TextStyle(
                        color: Colors.black87, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
