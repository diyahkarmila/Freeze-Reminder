import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freeze_reminder/home_screen.dart';
import 'package:freeze_reminder/inventory_screen.dart';

void main() {
  testWidgets('inventory displays sample foods and filters by search', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: InventoryScreen()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Inventaris'), findsWidgets);
    expect(find.text('Stroberi'), findsOneWidget);
    expect(find.text('Telur'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.enterText(find.byType(TextField), 'salmon');
    await tester.pumpAndSettle();

    expect(find.text('Salmon'), findsOneWidget);
    expect(find.text('Stroberi'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('inventory category filters list to selected storage', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: InventoryScreen()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Freezer'));
    await tester.pumpAndSettle();

    expect(find.text('Salmon'), findsOneWidget);
    expect(find.text('Stroberi'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('dashboard inventory navigation opens inventory screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('main-navigation-1')));
    await tester.pumpAndSettle();

    expect(find.text('Inventaris'), findsWidgets);
    expect(find.text('Stroberi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('dashboard see-all button opens inventory screen',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Lihat Semua'));
    await tester.pumpAndSettle();

    expect(find.text('Stroberi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('home add button opens and saves the add food screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('home-inventory-add')));
    await tester.pumpAndSettle();

    expect(find.text('Tambah Bahan'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('food-name-field')),
      'Dada Ayam',
    );
    await tester.tap(find.byKey(const ValueKey('food-category-field')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Daging').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('storage-Kulkas')));
    await tester.tap(find.byKey(const ValueKey('food-saved-date-picker')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pilih').last);
    await tester.pumpAndSettle();

    expect(find.text('4 hari'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('save-food-button')));
    await tester.pumpAndSettle();

    expect(find.text('Dada Ayam'), findsOneWidget);
    expect(find.textContaining('Daging  ·  Kulkas  ·  4 hari'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
