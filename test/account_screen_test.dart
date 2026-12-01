import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freeze_reminder/account_screen.dart';
import 'package:freeze_reminder/home_screen.dart';

void main() {
  testWidgets('account opens profile and keeps saved name in its summary', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AccountScreen(
          onHome: _noop,
          onInventory: _noop,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Akun Saya'), findsOneWidget);
    await tester.tap(find.text('Profil Saya'));
    await tester.pumpAndSettle();
    expect(find.text('Profil Saya'), findsOneWidget);

    await tester.enterText(find.byKey(const ValueKey('profile-name')), 'Rina');
    await tester.tap(find.text('Simpan Perubahan'));
    await tester.pumpAndSettle();

    expect(find.text('Rina'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('account settings exposes preference and display controls', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AccountScreen(
          onHome: _noop,
          onInventory: _noop,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pengaturan'));
    await tester.pumpAndSettle();

    expect(find.text('Notifikasi Pengingat'), findsOneWidget);
    expect(find.text('Rekomendasi Resep'), findsOneWidget);
    expect(find.text('Mode Gelap'), findsOneWidget);
    expect(find.text('Hapus Data Aplikasi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('home account tab opens the account screen', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('main-navigation-4')));
    await tester.pumpAndSettle();

    expect(find.text('Akun Saya'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

void _noop() {}
