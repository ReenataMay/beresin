import 'package:beresin/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('halaman login tampil', (t) async {
    await t.pumpWidget(const BeresinApp());
    expect(find.text('Masuk'), findsOneWidget);
  });
}
