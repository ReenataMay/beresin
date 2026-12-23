import 'package:flutter/material.dart';

import '../models/tugas.dart';
import '../services/tugas_service.dart';

/// Tambah tugas (tugas == null) atau edit tugas.
class FormTugasPage extends StatefulWidget {
  final Tugas? tugas;
  const FormTugasPage({super.key, this.tugas});

  @override
  State<FormTugasPage> createState() => _FormTugasPageState();
}

class _FormTugasPageState extends State<FormTugasPage> {
  final _form = GlobalKey<FormState>();
  late final _judul = TextEditingController(text: widget.tugas?.judul);
  late final _catatan = TextEditingController(text: widget.tugas?.catatan);
  late String _kategori = widget.tugas?.kategori ?? daftarKategori.first;
  late DateTime? _tenggat = widget.tugas?.tenggat;
  late bool _selesai = widget.tugas?.selesai ?? false;

  @override
  void dispose() {
    _judul.dispose();
    _catatan.dispose();
    super.dispose();
  }

  Future<void> _pilihTenggat(FormFieldState<DateTime> field) async {
    final awal = _tenggat ?? DateTime.now();
    final tanggal = await showDatePicker(
      context: context,
      initialDate: awal,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (tanggal == null || !mounted) return;
    final jam = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(awal),
    );
    if (jam == null || !mounted) return;
    setState(() => _tenggat = DateTime(
        tanggal.year, tanggal.month, tanggal.day, jam.hour, jam.minute));
    field.didChange(_tenggat);
  }

  void _simpan() {
    if (!_form.currentState!.validate()) return;
    tugasService.simpan(Tugas(
      id: widget.tugas?.id ?? '',
      judul: _judul.text.trim(),
      kategori: _kategori,
      tenggat: _tenggat!,
      catatan: _catatan.text.trim(),
      selesai: _selesai,
    ));
    Navigator.pop(context);
  }

  Future<void> _hapus() async {
    final warna = Theme.of(context).colorScheme;
    final yakin = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Hapus tugas?'),
        content: Text('"${widget.tugas!.judul}" akan dihapus permanen.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Batal')),
          FilledButton(
              style: FilledButton.styleFrom(
                  backgroundColor: warna.error,
                  foregroundColor: warna.onError),
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Hapus')),
        ],
      ),
    );
    if (yakin != true || !mounted) return;
    tugasService.hapus(widget.tugas!.id);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final edit = widget.tugas != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(edit ? 'Edit Tugas' : 'Tambah Tugas'),
        actions: [
          if (edit)
            IconButton(
              tooltip: 'Hapus tugas',
              color: Theme.of(context).colorScheme.error,
              icon: const Icon(Icons.delete_outline),
              onPressed: _hapus,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _judul,
                decoration: const InputDecoration(labelText: 'Judul tugas'),
                validator: (v) =>
                    (v?.trim().isEmpty ?? true) ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _kategori,
                decoration: const InputDecoration(labelText: 'Kategori'),
                items: [
                  for (final k in daftarKategori)
                    DropdownMenuItem(value: k, child: Text(k)),
                ],
                onChanged: (v) => _kategori = v!,
              ),
              const SizedBox(height: 16),
              FormField<DateTime>(
                initialValue: _tenggat,
                validator: (v) => v == null ? 'Pilih tenggat tugas' : null,
                builder: (field) => InkWell(
                  onTap: () => _pilihTenggat(field),
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Tanggal dan waktu tenggat',
                      errorText: field.errorText,
                      suffixIcon: const Icon(Icons.event),
                    ),
                    child: Text(_tenggat == null
                        ? 'Pilih tanggal dan waktu'
                        : formatTenggat(_tenggat!)),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _catatan,
                minLines: 4,
                maxLines: 6,
                decoration:
                    const InputDecoration(labelText: 'Catatan (opsional)'),
              ),
              if (edit)
                CheckboxListTile(
                  title: const Text('Tandai selesai'),
                  value: _selesai,
                  onChanged: (v) => setState(() => _selesai = v!),
                ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _simpan,
                child: Text(edit ? 'Simpan perubahan' : 'Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
