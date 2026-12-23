import 'package:flutter/material.dart';

import '../models/tugas.dart';

class KartuTugas extends StatelessWidget {
  final Tugas tugas;
  final VoidCallback onTap, onUbahStatus;
  const KartuTugas({
    super.key,
    required this.tugas,
    required this.onTap,
    required this.onUbahStatus,
  });

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          onTap: onTap,
          leading: IconButton(
            tooltip: tugas.selesai ? 'Tandai belum selesai' : 'Tandai selesai',
            onPressed: onUbahStatus,
            icon: Icon(
              tugas.selesai ? Icons.check_circle : Icons.circle_outlined,
              color:
                  tugas.selesai ? Theme.of(context).colorScheme.primary : null,
            ),
          ),
          title: Text(
            tugas.judul,
            style: tugas.selesai
                ? const TextStyle(decoration: TextDecoration.lineThrough)
                : null,
          ),
          subtitle:
              Text('${tugas.kategori} • ${formatTenggat(tugas.tenggat)}'),
        ),
      );
}
