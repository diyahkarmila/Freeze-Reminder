import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'auth_screen.dart';
import 'onboard3_screen.dart';
import 'onboarding_widgets.dart';

class Onboard2Screen extends StatelessWidget {
  const Onboard2Screen({super.key});

  void _skip(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
    );
  }

  void _next(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const Onboard3Screen()),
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
            preferredPhotoHeight: 350,
          );
          return Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 125,
                child: OnboardingHeader(page: 2, onSkip: () => _skip(context)),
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
                      'Jangan Lewatkan',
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
                      'Masa Simpannya',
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
                  'Dapatkan pengingat sebelum\nbahan kedaluwarsa agar tetap\naman dan segar.',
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
                      assetPath: 'assets/images/onboard_eggs.jpg',
                      alignment: Alignment(0, 0.55),
                    ),
                    Positioned(
                      top: layout.photoHeight < 110 ? 6 : 35,
                      left: 16,
                      right: 16,
                      child: Container(
                        height: 68,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFDFCF8),
                          borderRadius: BorderRadius.circular(17),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1F26352A),
                              blurRadius: 18,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Row(
                          children: [
                            CircleAvatar(
                              radius: 21,
                              backgroundColor: Color(0xFFFFF1BA),
                              child: Icon(
                                Icons.notifications,
                                color: AppColors.primary,
                                size: 21,
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Hampir Kedaluwarsa',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.text,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Bayam - 1 hari lagi',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.mutedText,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: Color(0xFF9AA79A),
                              size: 21,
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
                  page: 2,
                  buttonText: 'Next',
                  onNext: () => _next(context),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
