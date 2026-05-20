import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:praktikum5/main.dart'; // Pastikan nama package sesuai dengan pubspec.yaml Anda

void main() {
  testWidgets('Navigasi dan Validasi Kalkulator Test', (
    WidgetTester tester,
  ) async {
    // 1. Build aplikasi kita
    await tester.pumpWidget(const MyApp());

    // 2. Verifikasi bahwa halaman pertama yang muncul adalah Profile Card
    // Kita mencari teks yang ada di ProfilePage
    expect(find.text('Budi Santoso'), findsOneWidget);
    expect(find.text('Teknik Informatika'), findsOneWidget);

    // 3. Buka Drawer untuk pindah ke halaman Kalkulator
    // Mencari tombol menu (Drawer) biasanya menggunakan tooltip 'Open navigation menu'
    await tester.dragFrom(
      tester.getTopLeft(find.byType(Scaffold)),
      const Offset(300, 0),
    );
    await tester.pumpAndSettle(); // Tunggu animasi drawer selesai

    // 4. Tap menu "Halaman Kalkulator"
    await tester.tap(find.text('Halaman Kalkulator'));
    await tester.pumpAndSettle(); // Tunggu perpindahan halaman

    // 5. Verifikasi kita sudah di halaman Kalkulator
    expect(find.text('Hasil perhitungan'), findsOneWidget);

    // 6. Tes Validasi: Tekan tombol "+" tanpa input angka
    await tester.tap(find.text('+'));
    await tester.pump();

    // Sesuai logika di calculator_page.dart, harus muncul pesan error
    expect(find.text('Input tidak boleh kosong!'), findsOneWidget);
  });
}
