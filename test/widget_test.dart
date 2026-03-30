import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_2/main.dart';

void main() {
  testWidgets('Coffee page UI test', (WidgetTester tester) async {
    // Build app
    await tester.pumpWidget(const MyApp());

    // Cek apakah teks muncul
    expect(find.text("Time for a coffee break...."), findsOneWidget);

    // Cek tombol Get Started
    expect(find.text("Get Started"), findsOneWidget);

    // Cek apakah ada gambar
    expect(find.byType(Image), findsOneWidget);
  });
}