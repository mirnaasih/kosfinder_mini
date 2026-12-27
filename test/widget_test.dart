import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('search filters kos names', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'ANGGREK');
    await tester.pump();

    expect(find.text('Kos Anggrek'), findsOneWidget);
    expect(find.text('Kos Melati'), findsNothing);
  });

  testWidgets('empty state appears and clearing search restores the list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'tidak ada');
    await tester.pump();

    expect(find.text('Kos tidak ditemukan.'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus pencarian'));
    await tester.pump();

    expect(find.text('Kos tidak ditemukan.'), findsNothing);
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '',
    );

    await tester.enterText(find.byType(TextField), 'masih tidak ada');
    await tester.pump();
    await tester.tap(find.widgetWithText(TextButton, 'Hapus pencarian'));
    await tester.pump();

    expect(find.text('Kos tidak ditemukan.'), findsNothing);
    expect(find.text('Kos Melati'), findsOneWidget);
  });

  testWidgets('favorite button toggles its state', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byTooltip('Tambah ke favorit').first);
    await tester.pump();

    expect(find.byTooltip('Hapus dari favorit'), findsOneWidget);
  });
}
