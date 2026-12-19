class Tugas {
  final String id;
  final String judul;
  final String mataKuliah;
  final bool selesai;
  final String dibuatPada;
  final int prioritas;

  const Tugas({
    required this.id,
    required this.judul,
    required this.mataKuliah,
    required this.dibuatPada,
    this.selesai = false,
    this.prioritas = 2,
  });

  Tugas salinDengan({
    String? judul,
    String? mataKuliah,
    bool? selesai,
    int? prioritas,
  }) => Tugas(
        id: id,
        judul: judul ?? this.judul,
        mataKuliah: mataKuliah ?? this.mataKuliah,
        dibuatPada: dibuatPada,
        selesai: selesai ?? this.selesai,
        prioritas: prioritas ?? this.prioritas,
      );

  static String labelPrioritas(int prioritas) => switch (prioritas) {
        1 => 'Tinggi',
        3 => 'Rendah',
        _ => 'Sedang',
      };

  static DateTime? bacaTanggal(Tugas tugas) =>
      DateTime.tryParse(tugas.dibuatPada);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Tugas &&
          id == other.id &&
          judul == other.judul &&
          mataKuliah == other.mataKuliah &&
          dibuatPada == other.dibuatPada &&
          selesai == other.selesai &&
          prioritas == other.prioritas;

  @override
  int get hashCode =>
      Object.hash(id, judul, mataKuliah, dibuatPada, selesai, prioritas);
}
