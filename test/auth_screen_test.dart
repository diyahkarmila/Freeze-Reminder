import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freeze_reminder/auth_screen.dart';

void main() {
  testWidgets('login validates fields and opens registration', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Selamat Datang\nKembali!'), findsOneWidget);
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Password wajib diisi'), findsOneWidget);

    await tester.tap(find.text('Daftar sekarang'));
    await tester.pumpAndSettle();
    expect(find.text('Buat Akun Baru'), findsOneWidget);
    await tester.tap(find.byTooltip('Kembali'));
    await tester.pumpAndSettle();
    expect(find.text('Selamat Datang\nKembali!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('registration checks matching passwords', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama Lengkap'),
      'Dina',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'dina@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'password123',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Konfirmasi Password'),
      'different123',
    );
    await tester.tap(find.text('Daftar'));
    await tester.pumpAndSettle();

    expect(find.text('Password tidak sama'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('registration requires terms agreement', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama Lengkap'),
      'Dina',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'dina@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'password123',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Konfirmasi Password'),
      'password123',
    );
    await tester.tap(find.text('Daftar'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Setujui syarat dan ketentuan serta kebijakan privasi untuk melanjutkan.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('terms-checkbox')));
    await tester.tap(find.text('Daftar'));
    await tester.pumpAndSettle();
    expect(
      find.text('Pendaftaran belum terhubung ke layanan autentikasi.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('forgot password validates email and opens confirmation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lupa Password?'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Tidak perlu khawatir.'), findsOneWidget);
    await tester.tap(find.text('Kirim Link Reset'));
    await tester.pumpAndSettle();
    expect(find.text('Email wajib diisi'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'dina@example.com',
    );
    await tester.tap(find.text('Kirim Link Reset'));
    await tester.pumpAndSettle();

    expect(find.text('Cek Email Kamu'), findsOneWidget);
    expect(find.textContaining('dina@example.com'), findsOneWidget);
    await tester.tap(find.text('Buka Email'));
    await tester.pumpAndSettle();
    expect(
      find.text('Layanan email belum terhubung; belum ada link yang dikirim.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Kembali ke Login'));
    await tester.pumpAndSettle();
    expect(find.text('Selamat Datang\nKembali!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('new password validates confirmation', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: NewPasswordScreen()));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password Baru'),
      'password123',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Konfirmasi Password'),
      'another123',
    );
    await tester.tap(find.text('Simpan Password'));
    await tester.pumpAndSettle();

    expect(find.text('Password tidak sama'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
