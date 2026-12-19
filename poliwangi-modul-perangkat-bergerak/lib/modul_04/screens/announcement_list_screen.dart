import 'package:flutter/material.dart';
import '../models/announcement.dart';
import '../services/announcement_api.dart';
import '../widgets/announcement_card.dart';

class AnnouncementListScreen extends StatefulWidget {
  const AnnouncementListScreen({super.key, this.api});
  final AnnouncementApi? api;

  @override
  State<AnnouncementListScreen> createState() => _AnnouncementListScreenState();
}

class _AnnouncementListScreenState extends State<AnnouncementListScreen> {
  static const _kategori = ['Semua', 'Akademik', 'Beasiswa', 'Kegiatan', 'Prestasi'];
  late final AnnouncementApi _api = widget.api ?? AnnouncementApi();
  late Future<List<Announcement>> _futurePengumuman;
  String _kategoriTerpilih = 'Semua';

  @override
  void initState() {
    super.initState();
    _futurePengumuman = _api.ambilPengumuman();
  }

  @override
  void dispose() {
    _api.tutup();
    super.dispose();
  }

  Future<void> _muatUlang() async {
    final future = _api.ambilPengumuman();
    setState(() => _futurePengumuman = future);
    try { await future; } catch (_) {}
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Portal Pengumuman TRPL'),
          actions: [IconButton(onPressed: _muatUlang, icon: const Icon(Icons.refresh))],
        ),
        body: Column(children: [
          SizedBox(
            height: 58,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: _kategori.map((kategori) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(kategori),
                  selected: _kategoriTerpilih == kategori,
                  onSelected: (_) => setState(() => _kategoriTerpilih = kategori),
                ),
              )).toList(),
            ),
          ),
          const Divider(height: 1),
          Expanded(child: FutureBuilder<List<Announcement>>(
            future: _futurePengumuman,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.cloud_off, size: 48),
                    const SizedBox(height: 8),
                    Text('Gagal memuat pengumuman: ${snapshot.error}', textAlign: TextAlign.center),
                    TextButton(onPressed: _muatUlang, child: const Text('Coba lagi')),
                  ]),
                ));
              }
              final semua = snapshot.data ?? const <Announcement>[];
              final tampil = _kategoriTerpilih == 'Semua'
                  ? semua
                  : semua.where((item) => item.category.toLowerCase() == _kategoriTerpilih.toLowerCase()).toList();
              if (tampil.isEmpty) return const Center(child: Text('Belum ada pengumuman.'));
              return RefreshIndicator(
                onRefresh: _muatUlang,
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: tampil.length,
                  itemBuilder: (context, index) {
                    final item = tampil[index];
                    return AnnouncementCard(
                      announcement: item,
                      onTap: () => Navigator.push(context, MaterialPageRoute(
                        builder: (_) => AnnouncementDetailScreen(announcement: item),
                      )),
                    );
                  },
                ),
              );
            },
          )),
        ]),
      );
}

class AnnouncementDetailScreen extends StatelessWidget {
  const AnnouncementDetailScreen({super.key, required this.announcement});
  final Announcement announcement;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Detail Pengumuman')),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Text(announcement.category, style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(announcement.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Text('${announcement.author} • ${announcement.date}'),
          const Divider(height: 28),
          Text(announcement.content, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 16),
          Text('Dibaca ${announcement.readCount} kali'),
        ]),
      );
}
