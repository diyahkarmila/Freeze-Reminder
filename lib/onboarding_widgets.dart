import 'package:flutter/material.dart';

import 'app_colors.dart';

class OnboardingLayoutMetrics {
  final double titleTop;
  final double descriptionTop;
  final double photoTop;
  final double photoHeight;

  const OnboardingLayoutMetrics({
    required this.titleTop,
    required this.descriptionTop,
    required this.photoTop,
    required this.photoHeight,
  });

  factory OnboardingLayoutMetrics.forHeight(
    double height, {
    required double preferredPhotoHeight,
  }) {
    final titleTop = (height * 0.156).clamp(82.0, 132.0).toDouble();
    final descriptionTop = titleTop + 116;
    final photoTop = descriptionTop + 82;
    final controlsTop = height - (height * 0.17) - 52;
    final availablePhotoHeight = controlsTop - photoTop - 16;
    final photoHeight =
        availablePhotoHeight.clamp(70.0, preferredPhotoHeight).toDouble();

    return OnboardingLayoutMetrics(
      titleTop: titleTop,
      descriptionTop: descriptionTop,
      photoTop: photoTop,
      photoHeight: photoHeight,
    );
  }
}

class OnboardingHeader extends StatelessWidget {
  final int page;
  final VoidCallback onSkip;

  const OnboardingHeader({
    required this.page,
    required this.onSkip,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned(
          top: 12,
          left: 26,
          right: 22,
          child: _StatusBar(),
        ),
        Positioned(
          top: 39,
          right: 27,
          child: TextButton(
            onPressed: onSkip,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.mutedText,
              padding: const EdgeInsets.all(8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text(
              'Skip',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        Positioned(
          top: 11,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              width: 112,
              height: 33,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(19),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class OnboardingFooter extends StatelessWidget {
  final int page;
  final String buttonText;
  final VoidCallback onNext;

  const OnboardingFooter({
    required this.page,
    required this.buttonText,
    required this.onNext,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Stack(
        children: [
          Positioned(
            left: constraints.maxWidth < 360 ? 20 : 28,
            right: constraints.maxWidth < 360 ? 20 : 28,
            bottom: constraints.maxHeight * 0.17,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: List.generate(
                    3,
                    (index) => Padding(
                      padding: EdgeInsets.only(right: index == 2 ? 0 : 7),
                      child: _PageDot(active: page == index + 1),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: onNext,
                  child: Container(
                    height: constraints.maxWidth < 360 ? 48 : 52,
                    constraints: const BoxConstraints(minWidth: 112),
                    padding: EdgeInsets.symmetric(
                      horizontal: constraints.maxWidth < 360 ? 12 : 18,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.button,
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x20355C3E),
                          blurRadius: 12,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          buttonText,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: constraints.maxWidth < 360 ? 12 : 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(
                          width: constraints.maxWidth < 360 ? 8 : 12,
                        ),
                        const Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 134,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingPhoto extends StatelessWidget {
  final String assetPath;
  final Alignment alignment;

  const OnboardingPhoto({
    required this.assetPath,
    this.alignment = Alignment.center,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F26352A),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              assetPath,
              fit: BoxFit.cover,
              alignment: alignment,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x00000000),
                    Color(0x08000000),
                    Color(0x22000000),
                  ],
                  stops: [0.35, 0.75, 1],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '9:41',
          style: TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
        Row(
          children: [
            Icon(Icons.signal_cellular_alt, size: 15, color: Colors.black),
            SizedBox(width: 6),
            Icon(Icons.wifi, size: 15, color: Colors.black),
            SizedBox(width: 6),
            Icon(Icons.battery_full, size: 17, color: Colors.black),
          ],
        ),
      ],
    );
  }
}

class _PageDot extends StatelessWidget {
  final bool active;

  const _PageDot({required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: active ? 9 : 8,
      height: active ? 9 : 8,
      decoration: BoxDecoration(
        color: active ? AppColors.primary : AppColors.dotInactive,
        shape: BoxShape.circle,
      ),
    );
  }
}
