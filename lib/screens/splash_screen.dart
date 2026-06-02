import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/celebration_overlay.dart';
import '../widgets/feature_card.dart';
import '../widgets/splash_background.dart';
import '../widgets/wallet_icon.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  static const _totalMs = 9500;

  late final AnimationController _controller;

  late final Animation<double> _stickerProgress;
  late final Animation<double> _stickerOpacity;
  late final Animation<double> _walletScale;
  late final Animation<double> _walletOpacity;
  late final Animation<double> _blinkitOpacity;
  late final Animation<Offset> _blinkitSlide;
  late final Animation<double> _moneyOpacity;
  late final Animation<Offset> _moneySlide;
  late final Animation<double> _brandingLayout;
  late final List<Animation<double>> _cardOpacity;
  late final List<Animation<Offset>> _cardSlide;
  late final Animation<double> _listOpacity;
  late final Animation<double> _buttonOpacity;
  late final Animation<Offset> _buttonSlide;
  late final Animation<double> _giftCardOpacity;
  late final Animation<Offset> _giftCardSlide;
  late final Animation<double> _footerOpacity;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.light,
        statusBarColor: Colors.transparent,
      ),
    );

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: _totalMs),
    );

    // Phase 1: confetti from left/right (slow, full screen)
    _stickerProgress = _interval(0, 3800, Curves.easeInOut);
    _stickerOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(5200, 5800, Curves.easeIn),
      ),
    );

    // Phase 2: wallet icon in center (after confetti starts)
    _walletOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(2200, 2600, Curves.easeOut),
      ),
    );
    _walletScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 1.08)
            .chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 75,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.08, end: 1.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 25,
      ),
    ]).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(2200, 3000, Curves.linear),
      ),
    );

    // Phase 3: blinkit + MONEY text in center
    _blinkitOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(3200, 3600, Curves.easeOut),
      ),
    );
    _blinkitSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(3200, 3600, Curves.easeOutCubic),
      ),
    );
    _moneyOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(3500, 3900, Curves.easeOut),
      ),
    );
    _moneySlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(3500, 3900, Curves.easeOutCubic),
      ),
    );

    // Phase 4: hold 1s at center, then move branding to top
    _brandingLayout = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(4900, 5600, Curves.easeInOutCubic),
      ),
    );

    // Phase 5: list fades in as branding settles
    _listOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(5400, 5800, Curves.easeOut),
      ),
    );

    _cardOpacity = List.generate(3, (i) {
      final start = 5600 + i * 1000;
      return Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _controller,
          curve: _intervalCurve(start, start + 400, Curves.easeOut),
        ),
      );
    });
    _cardSlide = List.generate(3, (i) {
      final start = 5600 + i * 1000;
      return Tween<Offset>(
        begin: const Offset(0, 0.5),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: _intervalCurve(start, start + 450, Curves.easeOutCubic),
        ),
      );
    });

    _buttonOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(7600, 7950, Curves.easeOut),
      ),
    );
    _buttonSlide = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(7600, 8000, Curves.easeOutCubic),
      ),
    );

    _giftCardOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(8300, 8650, Curves.easeOut),
      ),
    );
    _giftCardSlide = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(8300, 8700, Curves.easeOutCubic),
      ),
    );

    _footerOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(9000, 9300, Curves.easeOut),
      ),
    );

    _controller.forward();
  }

  Animation<double> _interval(int startMs, int endMs, Curve curve) {
    return Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: _intervalCurve(startMs, endMs, curve),
      ),
    );
  }

  Interval _intervalCurve(int startMs, int endMs, Curve curve) {
    return Interval(startMs / _totalMs, endMs / _totalMs, curve: curve);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildBrandingBlock() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Opacity(
          opacity: _walletOpacity.value,
          child: Transform.scale(
            scale: _walletScale.value,
            child: const WalletIcon(size: 88),
          ),
        ),
        const SizedBox(height: 16),
        SlideTransition(
          position: _blinkitSlide,
          child: Opacity(
            opacity: _blinkitOpacity.value,
            child: const Text(
              'blinkit',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
                height: 1,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        SlideTransition(
          position: _moneySlide,
          child: Opacity(
            opacity: _moneyOpacity.value,
            child: const Text(
              'MONEY',
              style: TextStyle(
                color: Colors.white,
                fontSize: 34,
                fontWeight: FontWeight.w800,
                letterSpacing: 8,
                height: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: Stack(
        fit: StackFit.expand,
        children: [
          const SplashBackground(),
          SafeArea(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final layout = _brandingLayout.value;
                final showConfetti = _stickerOpacity.value > 0.01;

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _CircleIconButton(
                            icon: Icons.chevron_left_rounded,
                            onPressed: () => Navigator.maybePop(context),
                          ),
                          _CircleIconButton(
                            icon: Icons.settings_outlined,
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Stack(
                        clipBehavior: Clip.hardEdge,
                        children: [
                          if (showConfetti)
                            Positioned.fill(
                              child: CelebrationOverlay(
                                progress: _stickerProgress,
                                fadeOut: _stickerOpacity,
                              ),
                            ),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              const brandingHeight = 188.0;
                              const topSlotHeight = 210.0;
                              final centerY =
                                  (constraints.maxHeight - brandingHeight) / 2;
                              final topY = 4.0;
                              final brandingTop =
                                  centerY + (topY - centerY) * layout;

                              return Stack(
                                children: [
                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    top: brandingTop,
                                    child: Center(
                                      child: _buildBrandingBlock(),
                                    ),
                                  ),
                                  Positioned(
                                      left: 0,
                                      right: 0,
                                      top: topSlotHeight + 20,
                                      bottom: 0,
                                      child: Opacity(
                                        opacity: _listOpacity.value,
                                        child: ListView(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 20,
                                          ),
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          children: [
                                            for (var i = 0;
                                                i < kFeatureItems.length;
                                                i++) ...[
                                              if (i > 0)
                                                const SizedBox(height: 10),
                                              SlideTransition(
                                                position: _cardSlide[i],
                                                child: Opacity(
                                                  opacity:
                                                      _cardOpacity[i].value,
                                                  child: FeatureCard(
                                                    item: kFeatureItems[i],
                                                  ),
                                                ),
                                              ),
                                            ],
                                            const SizedBox(height: 16),
                                            SlideTransition(
                                              position: _buttonSlide,
                                              child: Opacity(
                                                opacity: _buttonOpacity.value,
                                                child: _AddMoneyButton(
                                                  onPressed: () {},
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 12),
                                            SlideTransition(
                                              position: _giftCardSlide,
                                              child: Opacity(
                                                opacity:
                                                    _giftCardOpacity.value,
                                                child:
                                                    const _ClaimGiftCardRow(),
                                              ),
                                            ),
                                            const SizedBox(height: 20),
                                            Opacity(
                                              opacity:
                                                  _footerOpacity.value * 0.35,
                                              child: const Text(
                                                'Enjoy seamless\none tap payments',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 28,
                                                  fontWeight: FontWeight.w800,
                                                  height: 1.15,
                                                  letterSpacing: -0.5,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF2A2A2A).withValues(alpha: 0.75),
          ),
          child: Icon(icon, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}

class _AddMoneyButton extends StatelessWidget {
  const _AddMoneyButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          height: 52,
          decoration: BoxDecoration(
            color: const Color(0xFF3B8C22),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Center(
            child: Text(
              'Add Money',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ClaimGiftCardRow extends StatelessWidget {
  const _ClaimGiftCardRow();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF111111),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.card_giftcard_outlined,
              color: Color(0xFFF5C842),
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Claim Gift Card',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Enter gift card details to claim your gift card',
                  style: TextStyle(
                    color: Color(0xFF888888),
                    fontSize: 11,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: Colors.white.withValues(alpha: 0.6),
            size: 22,
          ),
        ],
      ),
    );
  }
}
