
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../core/constants/app_routes.dart';
import '../../core/constants/api_constants.dart';
import '../../core/services/api_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  VideoPlayerController? _videoController;
  Timer? _fallbackTimer;

  String? _title;
  String? _subtitle;
  String? _buttonLabel;

  Color _textColor = Colors.white;
  Color _bgColor = const Color(0xFFFFB3C6);

  bool _videoReady = false;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _scale = CurvedAnimation(
      parent: _ctrl,
      curve: Curves.elasticOut,
    );

    _ctrl.forward();

    // Fallback if API or video cannot load.
    _fallbackTimer = Timer(
      const Duration(seconds: 15),
      _goToOnboarding,
    );

    _loadAnimation();
  }

  Future<void> _loadAnimation() async {
    try {
      final data = await ApiService.getLoginAnimation();

      if (!mounted) return;

      final video = data['video'];
      final text = data['text'];

      if (text is Map) {
        setState(() {
          _title = text['title']?.toString();
          _subtitle = text['subtitle']?.toString();
          _buttonLabel = text['button_label']?.toString();

          _textColor = _parseColor(
            text['text_color'],
            Colors.white,
          );

          _bgColor = _parseColor(
            text['bg_color'],
            const Color(0xFFFFB3C6),
          );
        });
      }

      if (video is Map &&
          video['is_active'] == true &&
          video['video_path'] != null) {
        final apiUri = Uri.parse(ApiConstants.baseUrl);

        final serverUri = Uri(
          scheme: apiUri.scheme,
          host: apiUri.host,
          port: apiUri.hasPort ? apiUri.port : null,
        );

        final videoUrl = serverUri.resolve(
          '/storage/${video['video_path']}',
        );

        final controller = VideoPlayerController.networkUrl(
          videoUrl,
        );

        await controller.initialize();

        if (!mounted) {
          await controller.dispose();
          return;
        }

        controller.setLooping(false);

        controller.addListener(() {
          if (!mounted || _navigated) return;

          final value = controller.value;

          if (value.isInitialized &&
              value.duration > Duration.zero &&
              value.position >= value.duration &&
              !value.isPlaying) {
            _goToOnboarding();
          }
        });

        setState(() {
          _videoController = controller;
          _videoReady = true;
        });

        _fallbackTimer?.cancel();

        await controller.play();
      }
    } catch (e) {
      debugPrint('Animation API error: $e');
    }
  }

  Color _parseColor(dynamic value, Color fallback) {
    if (value == null) return fallback;

    try {
      final hex = value.toString().replaceAll('#', '');
      return Color(int.parse('FF$hex', radix: 16));
    } catch (_) {
      return fallback;
    }
  }

  void _goToOnboarding() {
    if (!mounted || _navigated) return;

    _navigated = true;
    _fallbackTimer?.cancel();

    Navigator.pushReplacementNamed(
      context,
      AppRoutes.onboarding1,
    );
  }

  @override
  void dispose() {
    _fallbackTimer?.cancel();
    _videoController?.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (_videoReady && _videoController != null)
            FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _videoController!.value.size.width,
                height: _videoController!.value.size.height,
                child: VideoPlayer(_videoController!),
              ),
            )
          else
            Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    Color(0xFFFFB3C6),
                    Color(0xFFB3D4FF),
                    Color(0xFFFFF3E0),
                  ],
                  radius: 1.2,
                ),
              ),
              child: Center(
                child: ScaleTransition(
                  scale: _scale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'B',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown.shade700,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const _LogoCircle(),
                      const SizedBox(width: 6),
                      Text(
                        'B',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown.shade300,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          if (_title != null || _subtitle != null)
            Positioned(
              left: 24,
              right: 24,
              bottom: 100,
              child: Column(
                children: [
                  if (_title != null)
                    Text(
                      _title!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: _textColor,
                      ),
                    ),
                  if (_subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        _subtitle!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: _textColor,
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _LogoCircle extends StatelessWidget {
  const _LogoCircle();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            Colors.amber.shade600,
            Colors.amber.shade300,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Text(
          'B',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
