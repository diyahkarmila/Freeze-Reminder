import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freeze_reminder/onboard1_screen.dart';
import 'package:freeze_reminder/onboard2_screen.dart';
import 'package:freeze_reminder/onboard3_screen.dart';
import 'package:freeze_reminder/onboarding_widgets.dart';

void main() {
  testWidgets('onboarding photos do not overlap footer actions', (tester) async {
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final pages = [
      (const Onboard1Screen(), 'Makananmu', 'Next', 'Catat dan atur semua bahan'),
      (
        const Onboard2Screen(),
        'Masa Simpannya',
        'Next',
        'Dapatkan pengingat sebelum',
      ),
      (
        const Onboard3Screen(),
        'Ide Masakan',
        'Mulai Sekarang',
        'Dapatkan rekomendasi resep',
      ),
    ];

    for (final size in [
      const Size(390, 844),
      const Size(390, 640),
      const Size(320, 600),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;

      for (final page in pages) {
        await tester.pumpWidget(MaterialApp(home: page.$1));
        await tester.pumpAndSettle();

        final photoRect = tester.getRect(find.byType(OnboardingPhoto));
        final titleRect = tester.getRect(find.text(page.$2));
        final descriptionRect = tester.getRect(find.textContaining(page.$4));
        final actionRect = tester.getRect(find.text(page.$3));

        expect(
          titleRect.bottom,
          lessThanOrEqualTo(descriptionRect.top),
          reason: '${page.$1.runtimeType} at $size',
        );
        expect(photoRect.bottom, lessThanOrEqualTo(actionRect.top));
        final exception = tester.takeException();
        expect(
          exception,
          isNull,
          reason: '${page.$1.runtimeType} at $size',
        );
      }
    }
  });
}
