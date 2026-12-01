import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'auth_screen.dart';
import 'onboard2_screen.dart';
import 'onboarding_widgets.dart';

class Onboard1Screen extends StatelessWidget {
  const Onboard1Screen({super.key});

  void _openHome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
    );
  }

  void _openOnboard2(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const Onboard2Screen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final height = constraints.maxHeight;
          final titleFontSize = constraints.maxWidth < 360 ? 24.0 : 28.0;
          final layout = OnboardingLayoutMetrics.forHeight(
            height,
            preferredPhotoHeight: 286,
          );
          return Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 125,
                child:
                    OnboardingHeader(page: 1, onSkip: () => _openHome(context)),
              ),
              Positioned(
                top: layout.titleTop,
                left: 24,
                right: 24,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Kelola Bahan',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.text,
                        fontFamily: 'serif',
                        fontSize: titleFontSize,
                        height: 1.02,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.2,
                      ),
                    ),
                    Text(
                      'Makananmu',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.text,
                        fontFamily: 'serif',
                        fontSize: titleFontSize,
                        height: 1.02,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.2,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: layout.descriptionTop,
                left: 24,
                right: 24,
                child: const Text(
                  'Catat dan atur semua bahan\nmakanan di kulkas dengan\nlebih rapi.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 15,
                    height: 1.34,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Positioned(
                top: layout.photoTop,
                left: 28,
                right: 28,
                height: layout.photoHeight,
                child: const OnboardingPhoto(
                  assetPath: 'assets/images/onboard_foods.jpg',
                  alignment: Alignment(0, 0.15),
                ),
              ),
              Positioned.fill(
                child: OnboardingFooter(
                  page: 1,
                  buttonText: 'Next',
                  onNext: () => _openOnboard2(context),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
