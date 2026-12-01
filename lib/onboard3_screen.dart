import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'auth_screen.dart';
import 'onboarding_widgets.dart';

class Onboard3Screen extends StatelessWidget {
  const Onboard3Screen({super.key});

  void _finish(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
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
            preferredPhotoHeight: 300,
          );
          final cardTop = layout.photoHeight < 210 ? 8.0 : 28.0;
          final cardHeight =
              (layout.photoHeight - cardTop - 8).clamp(70.0, 174.0).toDouble();
          return Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 125,
                child: OnboardingHeader(
                  page: 3,
                  onSkip: () => _finish(context),
                ),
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
                      'Temukan',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.text,
                        fontFamily: 'serif',
                        fontSize: titleFontSize,
                        height: 1.02,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1,
                      ),
                    ),
                    Text(
                      'Ide Masakan',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.text,
                        fontFamily: 'serif',
                        fontSize: titleFontSize,
                        height: 1.02,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1,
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
                  'Dapatkan rekomendasi resep\nberdasarkan bahan yang kamu miliki,\nterutama yang perlu segera digunakan.',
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
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const OnboardingPhoto(
                      assetPath: 'assets/images/onboard_recipe.jpg',
                      alignment: Alignment(0, 0.15),
                    ),
                    Positioned(
                      top: cardTop,
                      left: 14,
                      right: 14,
                      child: Container(
                        height: cardHeight,
                        padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFDFCF8),
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1F26352A),
                              blurRadius: 18,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                'assets/images/onboard_recipe.jpg',
                                height: cardHeight - 58,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                alignment: const Alignment(0, 0.42),
                              ),
                            ),
                            const Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Nasi Goreng Sayur',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.text,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.favorite_border,
                                  color: Color(0xFFC45D5D),
                                  size: 17,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned.fill(
                child: OnboardingFooter(
                  page: 3,
                  buttonText: 'Mulai Sekarang',
                  onNext: () => _finish(context),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
