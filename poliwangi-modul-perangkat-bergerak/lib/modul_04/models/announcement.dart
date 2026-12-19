class Announcement {
  final int id;
  final String title;
  final String content;
  final String author;
  final String category;
  final String date;
  final int readCount;

  const Announcement({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.category,
    required this.date,
    required this.readCount,
  });

  factory Announcement.fromJson(Map<String, dynamic> json) => Announcement(
        id: json['id'] is int ? json['id'] as int : int.tryParse('${json['id']}') ?? 0,
        title: json['title'] as String? ?? 'Tanpa Judul',
        content: json['content'] as String? ?? json['body'] as String? ?? '',
        author: json['author'] as String? ?? 'Admin Jurusan',
        category: json['category'] as String? ?? 'Akademik',
        date: json['date'] as String? ?? '2026-09-01',
        readCount: json['readCount'] is int ? json['readCount'] as int : 0,
      );

  static List<Announcement> getSampleAnnouncements() => const [
        Announcement(
          id: 1,
          title: 'Jadwal Daftar Ulang Semester Ganjil 2026/2027',
          content: 'Diberitahukan kepada seluruh mahasiswa TRPL Poliwangi untuk melakukan daftar ulang secara online.',
          author: 'Bagian Akademik Poliwangi',
          category: 'Akademik',
          date: '2026-09-01',
          readCount: 120,
        ),
        Announcement(
          id: 2,
          title: 'Pembukaan Beasiswa Prestasi D3/D4 TRPL',
          content: 'Pendaftaran beasiswa prestasi akademik dan non-akademik telah dibuka.',
          author: 'Kemahasiswaan Poliwangi',
          category: 'Beasiswa',
          date: '2026-09-05',
          readCount: 85,
        ),
        Announcement(
          id: 3,
          title: 'Seminar Teknologi Mobile',
          content: 'Mahasiswa diundang mengikuti seminar pengembangan aplikasi mobile.',
          author: 'Program Studi TRPL',
          category: 'Kegiatan',
          date: '2026-09-10',
          readCount: 64,
        ),
      ];
}
