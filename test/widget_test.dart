import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freeze_reminder/app.dart';

void main() {
  testWidgets('onboarding opens with its bundled food photo', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const FreezeReminderApp());
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Makananmu'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
