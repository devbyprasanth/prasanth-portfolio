import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/constants/app_assets.dart';
import 'package:prasanth_portfolio/core/theme/app_colors.dart';

/// Fast, lightweight startup splash overlay.
/// On Web, `web/index.html` already renders the preloader during engine boot,
/// so the home page appears immediately with zero extra wait. On native
/// Android/iOS, plays a quick ~380ms entrance + fade-out and unmounts cleanly.
class PortfolioSplashOverlay extends StatefulWidget {
  const PortfolioSplashOverlay({super.key, required this.child});

  final Widget child;

  @override
  State<PortfolioSplashOverlay> createState() => _PortfolioSplashOverlayState();
}

class _PortfolioSplashOverlayState extends State<PortfolioSplashOverlay>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation<double>? _introScale;
  Animation<double>? _introOpacity;

  Timer? _holdTimer;
  bool _fadingOut = false;
  bool _dismissed = kIsWeb;

  @override
  void initState() {
    super.initState();
    if (_dismissed) return;

    final controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
    );
    _controller = controller;
    _introScale = Tween<double>(
      begin: 0.96,
      end: 1.0,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutCubic));
    _introOpacity = CurvedAnimation(parent: controller, curve: Curves.easeOut);

    controller.forward();
    _holdTimer = Timer(const Duration(milliseconds: 240), _startExit);
  }

  void _startExit() {
    if (!mounted) return;
    setState(() => _fadingOut = true);
    _holdTimer = Timer(const Duration(milliseconds: 150), () {
      if (mounted) setState(() => _dismissed = true);
    });
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_dismissed) {
      return widget.child;
    }

    return Stack(
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            ignoring: _fadingOut,
            child: AnimatedOpacity(
              opacity: _fadingOut ? 0.0 : 1.0,
              duration: const Duration(milliseconds: 140),
              curve: Curves.easeOut,
              child: ColoredBox(
                color: AppColors.darkScaffoldBg,
                child: Center(
                  child: FadeTransition(
                    opacity: _introOpacity!,
                    child: ScaleTransition(
                      scale: _introScale!,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 144,
                            height: 144,
                            padding: const EdgeInsets.all(4.5),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  AppColors.primaryBlue,
                                  AppColors.cyanAccent,
                                ],
                              ),
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                AppAssets.profilePhoto,
                                fit: BoxFit.cover,
                                cacheWidth: 360,
                              ),
                            ),
                          ),
                          const SizedBox(height: 22),
                          const Text(
                            'PRASANTH KARUNAKARAN',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.8,
                              decoration: TextDecoration.none,
                            ),
                          ),
                          const SizedBox(height: 7),
                          const Text(
                            'Flutter Developer · Mobile & AI',
                            style: TextStyle(
                              color: AppColors.skyBlue,
                              fontSize: 15.5,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.4,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
