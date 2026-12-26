
import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constants/app_routes.dart';
import '../../core/models/bag_item.dart';
import '../../core/widgets/product_card.dart';
import '../../core/widgets/search_bar_button.dart';
import '../product/product_detail_screen.dart';

// ── Banner Data ──────────────────────────────

class _BannerData {
  const _BannerData(
    this.title,
    this.subtitle,
    this.buttonLabel,
    this.bgColor,
    this.imagePath,
  );

  final String title;
  final String subtitle;
  final String buttonLabel;
  final String imagePath;
  final Color bgColor;
}

const _banners = [
  _BannerData(
    'Trending 🔥',
    "Explore and Order now! Don't miss it.",
    'Top sell!',
    Color(0xFF1A2B4A),
    'assets/images/banner1.jpg',
  ),
  _BannerData(
    'New Arrivals ✨',
    "Fresh styles just landed. Shop before they're gone.",
    'Shop now',
    Color(0xFF2E4A1A),
    'assets/images/banner2.jpg',
  ),
  _BannerData(
    'Flash Sale ⚡',
    'Up to 50% off — today only. Grab yours fast!',
    'See deals',
    Color(0xFF4A1A2B),
    'assets/images/banner3.jpg',
  ),
];

// ── Brand Data ──────────────────────────────

const _brands = [
  (label: 'All', image: 'assets/images/all_logo.png'),
  (label: 'Pedro', image: 'assets/images/pedro_logo.png'),
  (label: 'Nike', image: 'assets/images/nike_logo.png'),
  (label: 'GUCCI', image: 'assets/images/gucci_logo.png'),
  (label: 'Lacoste', image: 'assets/images/lacoste_logo.png'),
];

// ── Home Screen ─────────────────────────────

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openDetail(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.productDetail);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Search Bar ──────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Row(
                  children: [
                    const Expanded(
                      child: SearchBarButton(hint: 'Search on B-B'),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: const Icon(
                        Icons.notifications_outlined,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Banner Carousel ──────────────────
            const SliverToBoxAdapter(child: _BannerCarousel()),

            // ── Brand Logos ──────────────────────
            SliverToBoxAdapter(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Row(
                  children: [
                    for (final brand in _brands)
                      Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: _BrandLogo(
                          image: brand.image,
                          label: brand.label,
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // ── Featured Item ────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                child: GestureDetector(
                  onTap: () => _openDetail(context),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: SizedBox(
                            width: 90,
                            height: 90,
                            child: Image.asset(
                              'assets/images/pedro_logo.png',
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => Container(
                                color: Colors.grey.shade200,
                                child: const Icon(Icons.shopping_bag,
                                    size: 44, color: Colors.grey),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Pedro',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Discount 29%',
                                style: TextStyle(
                                    color: Colors.grey, fontSize: 12),
                              ),
                              const SizedBox(height: 10),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 6),
                                ),
                                onPressed: () => _openDetail(context),
                                child: const Text('Order now',
                                    style: TextStyle(fontSize: 12)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // ── Special Item Title ───────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 4, 16, 10),
                child: Text(
                  'Special Item',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ),

            // ── Product Grid ─────────────────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, i) => ProductCard(
                    item: kSampleItems[i],
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.productDetail,
                      arguments: ProductDetailArgs(
                        imageUrl: kSampleItems[i].imageUrl,
                        name: kSampleItems[i].name,
                        brand: kSampleItems[i].name,
                        price: double.parse(
                          kSampleItems[i].price.replaceAll(r'$', ''),
                        ),
                      ),
                    ),
                  ),
                  childCount: kSampleItems.length,
                ),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.78,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Banner Carousel ─────────────────────────

class _BannerCarousel extends StatefulWidget {
  const _BannerCarousel();

  @override
  State<_BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<_BannerCarousel>
    with SingleTickerProviderStateMixin {
  final _controller = PageController();
  late final AnimationController _fadeCtrl;
  late final Animation<double> _fadeAnim;
  Timer? _timer;
  int _current = 0;

  @override
  void initState() {
    super.initState();

    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);
    _fadeCtrl.forward();

    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!_controller.hasClients) return;
      _controller.animateToPage(
        (_current + 1) % _banners.length,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ColoredBox(
          color: const Color(0xFF1A2B4A),
          child: SizedBox(
            height: 160,
            child: Stack(
            children: [
              // ── Slides ──────────────────────
              PageView.builder(
                controller: _controller,
                itemCount: _banners.length,
                onPageChanged: (i) {
                  _fadeCtrl
                    ..reset()
                    ..forward();
                  setState(() => _current = i);
                },
                itemBuilder: (_, i) {
                  final b = _banners[i];
                  return FadeTransition(
                    opacity: i == _current
                        ? _fadeAnim
                        : const AlwaysStoppedAnimation(1),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Background image
                        Positioned.fill(
                          child: Image.asset(
                            b.imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: b.bgColor,
                              child: const Center(
                                child: Icon(Icons.image_not_supported,
                                    color: Colors.white38, size: 40),
                              ),
                            ),
                          ),
                        ),

                        // Dark gradient overlay (left → right)
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Colors.black.withValues(alpha: 0.72),
                                Colors.black.withValues(alpha: 0.1),
                              ],
                            ),
                          ),
                        ),

                        // Text content
                        Padding(
                          padding:
                              const EdgeInsets.fromLTRB(16, 12, 16, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                b.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  shadows: [
                                    Shadow(
                                        blurRadius: 4,
                                        color: Colors.black54),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                b.subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 5),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  b.buttonLabel,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              // ── Dot indicators ───────────────
              Positioned(
                bottom: 8,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < _banners.length; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        width: i == _current ? 18 : 6,
                        height: 6,
                        margin:
                            const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          color: i == _current
                              ? Colors.white
                              : Colors.white38,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),     // Stack
          ),     // SizedBox
        ),       // ColoredBox
      ),         // ClipRRect
    );           // Padding
  }
}

// ── Brand Logo ──────────────────────────────

class _BrandLogo extends StatelessWidget {
  const _BrandLogo({required this.image, required this.label});

  final String image;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              image,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.store, size: 24, color: Colors.grey),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
              fontSize: 11, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
