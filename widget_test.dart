import 'package:beresin/main.dart';
import 'package:beresin/pages/form_tugas_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('halaman login tampil', (t) async {
    await t.pumpWidget(const BeresinApp());
    expect(find.text('Masuk'), findsOneWidget);
  });

  testWidgets('form tugas menolak isian kosong', (t) async {
    await t.pumpWidget(const MaterialApp(home: FormTugasPage()));
    await t.ensureVisible(find.text('Simpan'));
    await t.pumpAndSettle();
    await t.tap(find.text('Simpan'));
    await t.pump();
    expect(find.text('Wajib diisi'), findsOneWidget);
    expect(find.text('Pilih tenggat tugas'), findsOneWidget);
  });
}
