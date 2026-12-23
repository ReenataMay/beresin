import 'package:flutter/material.dart';

import '../models/tugas.dart';
import '../services/tugas_service.dart';
import 'home_page.dart';

class TugasPage extends StatefulWidget {
  const TugasPage({super.key});
  @override
  State<TugasPage> createState() => _TugasPageState();
}

class _TugasPageState extends State<TugasPage> {
  /// null = semua, false = belum selesai, true = selesai.
  bool? _filter;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Tugas')),
        floatingActionButton: FloatingActionButton(
          tooltip: 'Tambah tugas',
          onPressed: () => bukaForm(context),
          child: const Icon(Icons.add),
        ),
        body: ListenableBuilder(
          listenable:
              Listenable.merge([tugasService.daftar, tugasService.galat]),
          builder: (context, _) {
            final tampil = tugasService.daftar.value
                .where((t) => _filter == null || t.selesai == _filter)
                .toList();
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    for (final (label, nilai) in const [
                      ('Semua', null),
                      ('Belum selesai', false),
                      ('Selesai', true),
                    ])
                      ChoiceChip(
                        label: Text(label),
                        selected: _filter == nilai,
                        onSelected: (_) => setState(() => _filter = nilai),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (tugasService.galat.value != null)
                  Text(tugasService.galat.value!),
                if (tampil.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(32),
                    child: Text('Belum ada tugas.', textAlign: TextAlign.center),
                  ),
                for (final t in tampil) kartu(context, t),
              ],
            );
          },
        ),
      );
}
