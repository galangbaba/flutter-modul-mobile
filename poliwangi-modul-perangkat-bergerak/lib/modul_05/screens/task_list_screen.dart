import 'dart:async';
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_storage.dart';
import '../widgets/task_tile.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key, this.storage});
  final TaskStorage? storage;

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  late final TaskStorage _storage = widget.storage ?? const TaskStorage();
  List<Task>? _tugas;
  Object? _error;
  bool _sedangMenyimpan = false;

  @override
  void initState() {
    super.initState();
    unawaited(_muat());
  }

  Future<void> _muat() async {
    setState(() { _tugas = null; _error = null; });
    try {
      final hasil = await _storage.muat();
      if (mounted) setState(() => _tugas = hasil);
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  void _pesan(String teks) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(teks)));
  }

  String _rapikanPesan(Object error) => error.toString().replaceFirst('Exception: ', '');

  Future<bool> _simpanDaftar(List<Task> daftarBaru, {
    String? pesan, List<Task>? daftarSebelumnya,
  }) async {
    final cadangan = daftarSebelumnya ?? _tugas;
    setState(() { _tugas = daftarBaru; _sedangMenyimpan = true; });
    try {
      await _storage.simpan(daftarBaru);
      if (!mounted) return true;
      setState(() => _sedangMenyimpan = false);
      if (pesan != null) _pesan(pesan);
      return true;
    } catch (e) {
      if (!mounted) return false;
      setState(() { _tugas = cadangan; _sedangMenyimpan = false; });
      _pesan('Gagal menyimpan: ${_rapikanPesan(e)}');
      return false;
    }
  }

  Future<void> _ubahStatus(Task tugas) async {
    final sekarang = _tugas;
    if (sekarang == null || _sedangMenyimpan) return;
    final baru = sekarang.map((t) =>
      t.id == tugas.id ? t.copyWith(done: !t.done) : t).toList();
    await _simpanDaftar(baru, daftarSebelumnya: sekarang);
  }

  Future<void> _tambahTugas() async {
    final judul = TextEditingController();
    final matkul = TextEditingController();
    final hasil = await showDialog<List<String>>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Tugas'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: judul, autofocus: true,
            decoration: const InputDecoration(labelText: 'Judul tugas')),
          TextField(controller: matkul,
            decoration: const InputDecoration(labelText: 'Mata kuliah')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          FilledButton(onPressed: () {
            if (judul.text.trim().isEmpty) return;
            Navigator.pop(context, [judul.text.trim(),
              matkul.text.trim().isEmpty ? 'Umum' : matkul.text.trim()]);
          }, child: const Text('Simpan')),
        ],
      ),
    );
    judul.dispose(); matkul.dispose();
    if (hasil == null || _tugas == null) return;
    final sekarang = _tugas!;
    final baru = [...sekarang, Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: hasil[0], course: hasil[1],
      createdAt: DateTime.now().toIso8601String(),
    )];
    await _simpanDaftar(baru, pesan: 'Tugas berhasil ditambahkan.',
      daftarSebelumnya: sekarang);
  }

  Future<void> _hapusSelesai() async {
    final sekarang = _tugas;
    if (sekarang == null) return;
    final baru = sekarang.where((t) => !t.done).toList();
    await _simpanDaftar(baru, pesan: 'Tugas selesai dihapus.',
      daftarSebelumnya: sekarang);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Tugas'),
        actions: [
          IconButton(tooltip: 'Hapus tugas selesai',
            onPressed: _sedangMenyimpan ? null : _hapusSelesai,
            icon: const Icon(Icons.cleaning_services_outlined)),
          IconButton(tooltip: 'Muat ulang', onPressed: _muat,
            icon: const Icon(Icons.refresh)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _sedangMenyimpan || _tugas == null ? null : _tambahTugas,
        icon: const Icon(Icons.add), label: const Text('Tambah Tugas')),
      body: _tugas == null
          ? Center(child: _error == null
              ? const CircularProgressIndicator()
              : Column(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.error_outline, size: 48),
                  const SizedBox(height: 8),
                  Text('Gagal memuat tugas: ${_rapikanPesan(_error!)}'),
                  TextButton(onPressed: _muat, child: const Text('Coba lagi')),
                ]))
          : _tugas!.isEmpty
              ? const Center(child: Text('Belum ada tugas. Tekan Tambah Tugas.'))
              : Column(children: [
                  if (_sedangMenyimpan) const LinearProgressIndicator(),
                  Expanded(child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _tugas!.length,
                    itemBuilder: (context, index) => TaskTile(
                      task: _tugas![index], onToggle: _ubahStatus),
                  )),
                ]),
    );
  }
}
