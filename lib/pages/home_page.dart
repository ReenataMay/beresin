import 'package:flutter/material.dart';

import '../models/tugas.dart';
import '../services/tugas_service.dart';
import '../widgets/kartu_tugas.dart';
import 'form_tugas_page.dart';
import 'profile_page.dart';
import 'tugas_page.dart';

void bukaForm(BuildContext context, [Tugas? tugas]) => Navigator.push(context,
    MaterialPageRoute(builder: (_) => FormTugasPage(tugas: tugas)));

Widget kartu(BuildContext context, Tugas t) => KartuTugas(
      tugas: t,
      onTap: () => bukaForm(context, t),
      onUbahStatus: () => tugasService.simpan(t.salin(selesai: !t.selesai)),
    );

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _i = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: [
          const _Beranda(),
          const TugasPage(),
          const ProfilePage(),
        ][_i],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _i,
          onDestinationSelected: (i) => setState(() => _i = i),
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Beranda'),
            NavigationDestination(icon: Icon(Icons.list), label: 'Tugas'),
            NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Profil'),
          ],
        ),
      );
}

class _Beranda extends StatelessWidget {
  const _Beranda();

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Tambah tugas',
        onPressed: () => bukaForm(context),
        child: const Icon(Icons.add),
      ),
      body: ValueListenableBuilder<List<Tugas>>(
        valueListenable: tugasService.daftar,
        builder: (context, semua, _) {
          final selesai = semua.where((t) => t.selesai).length;
          final dekat = semua.where((t) => !t.selesai).take(3);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                color: tema.colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Progres tugas'),
                      const SizedBox(height: 8),
                      Text('$selesai dari ${semua.length} tugas selesai',
                          style: tema.textTheme.headlineSmall),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                          value: semua.isEmpty ? 0 : selesai / semua.length),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Tenggat terdekat', style: tema.textTheme.titleMedium),
              const SizedBox(height: 8),
              if (dekat.isEmpty) const Text('Tidak ada tugas yang menunggu.'),
              for (final t in dekat) kartu(context, t),
            ],
          );
        },
      ),
    );
  }
}
