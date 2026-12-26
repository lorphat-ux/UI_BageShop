import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/widgets/qty_control.dart';

// ── Argument model passed via Navigator ──────

class ProductDetailArgs {
  final String imageUrl;
  final String name;
  final String brand;
  final double price;

  const ProductDetailArgs({
    required this.imageUrl,
    required this.name,
    required this.brand,
    required this.price,
  });
}

// ── Screen ───────────────────────────────────

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _qty = 1;
  String _variant = 'Stock';

  @override
  Widget build(BuildContext context) {
    // Read args passed from card tap — fall back to defaults if none
    final args = ModalRoute.of(context)?.settings.arguments;
    final ProductDetailArgs data = args is ProductDetailArgs
        ? args
        : const ProductDetailArgs(
            imageUrl: '',
            name: 'Product',
            brand: 'Brand',
            price: 97.69,
          );

    final total = (data.price * _qty).toStringAsFixed(2);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // ── Hero image ───────────────
                    Stack(
                      children: [
                        SizedBox(
                          height: 300,
                          width: double.infinity,
                          child: data.imageUrl.isNotEmpty
                              ? Image.network(
                                  data.imageUrl,
                                  fit: BoxFit.cover,
                                  loadingBuilder: (_, child, progress) {
                                    if (progress == null) return child;
                                    return Container(
                                      color: Colors.grey.shade100,
                                      child: const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    );
                                  },
                                  errorBuilder: (_, __, ___) =>
                                      _fallbackImage(),
                                )
                              : _fallbackImage(),
                        ),
                        // back button
                        Positioned(
                          top: 10,
                          left: 4,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.85),
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                        // favourite button
                        Positioned(
                          top: 14,
                          right: 14,
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.85),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.favorite_border,
                                color: Colors.red, size: 20),
                          ),
                        ),
                      ],
                    ),

                    // ── Product info ─────────────
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // rating + share
                          Row(
                            children: const [
                              Icon(Icons.star,
                                  color: Colors.amber, size: 16),
                              Text(' 4.8 (1m)',
                                  style: TextStyle(fontSize: 13)),
                              Spacer(),
                              Icon(Icons.share_outlined, size: 20),
                            ],
                          ),
                          const SizedBox(height: 6),

                          // name
                          Text(
                            data.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),

                          // price
                          Text(
                            '\$${data.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2C2C2C),
                            ),
                          ),
                          const SizedBox(height: 8),

                          // description
                          const Text(
                            'Premium quality product. Crafted with care and built to last. A perfect addition to your collection.',
                            style: TextStyle(
                                color: Colors.grey, fontSize: 13),
                          ),
                          const SizedBox(height: 14),

                          // stock badge
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: kGrey,
                                  borderRadius:
                                      BorderRadius.circular(6),
                                ),
                                child: const Text('Stock',
                                    style: TextStyle(fontSize: 12)),
                              ),
                              const SizedBox(width: 8),
                              const Text('In Stock',
                                  style: TextStyle(
                                      color: Colors.green,
                                      fontSize: 13)),
                            ],
                          ),
                          const SizedBox(height: 10),

                          // brand
                          Row(
                            children: [
                              Text(
                                data.brand,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13),
                              ),
                              const SizedBox(width: 6),
                              const Icon(Icons.verified,
                                  color: Colors.green, size: 16),
                            ],
                          ),
                          const SizedBox(height: 14),

                          // quantity
                          Row(
                            children: [
                              const Text('Quantity: ',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600)),
                              const SizedBox(width: 10),
                              QtyControl(
                                qty: _qty,
                                onDec: () => setState(
                                    () => _qty = (_qty - 1).clamp(1, 99)),
                                onInc: () =>
                                    setState(() => _qty++),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),

                          // variation
                          const Text('Variation: ',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _VariantChip(
                                label: 'Stock',
                                selected: _variant == 'Stock',
                                onTap: () => setState(
                                    () => _variant = 'Stock'),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text('$_variant: In Stock',
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey)),
                                  Text(
                                      'Price: \$${data.price.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey)),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Bottom bar ───────────────────
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Text(
                    'Total: \$$total ($_qty)',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kDark,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                    ),
                    onPressed: () => Navigator.pushNamed(
                        context, AppRoutes.confirmOrder),
                    child: const Text('Add to Cart',
                        style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fallbackImage() {
    return Container(
      height: 300,
      color: Colors.grey.shade100,
      child: const Center(
        child: Icon(Icons.shopping_bag, size: 140, color: Colors.grey),
      ),
    );
  }
}

// ── Variant chip ─────────────────────────────

class _VariantChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _VariantChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? kDark : kGrey,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
              color: selected ? Colors.white : Colors.black,
              fontSize: 13),
        ),
      ),
    );
  }
}
