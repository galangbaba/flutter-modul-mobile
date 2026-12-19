import 'package:flutter/material.dart';
import '../../hasil_pilih.dart';

class BagianLampiran extends StatelessWidget {
  const BagianLampiran({
    super.key,
    required this.hasil,
    required this.lampiran,
    required this.memilih,
    required this.onPilih,
    required this.onPengaturan,
  });

  final HasilPilih? hasil;
  final String? lampiran;
  final bool memilih;
  final ValueChanged<SumberLampiran> onPilih;
  final VoidCallback onPengaturan;

  @override
  Widget build(BuildContext context) {
    final perluPengaturan =
        hasil is DitolakPermanen || hasil is LayananMati;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final sumber in SumberLampiran.values)
            OutlinedButton(
              onPressed: memilih ? null : () => onPilih(sumber),
              child: Text('Pilih ${sumber.name}'),
            ),
        ]),
        if (lampiran != null) Text('Lampiran: $lampiran'),
        if (pesan(hasil) != null) Text(pesan(hasil)!),
        if (perluPengaturan)
          TextButton(
            onPressed: onPengaturan,
            child: const Text('Buka pengaturan'),
          ),
      ],
    );
  }

  static String? pesan(HasilPilih? hasil) => switch (hasil) {
        null => null,
        Berhasil() => 'Lampiran berhasil dipilih.',
        Dibatalkan() => 'Pemilihan dibatalkan.',
        Ditolak() => 'Izin ditolak. Coba pilih kembali.',
        DitolakPermanen() => 'Izin ditolak permanen. Ubah di pengaturan.',
        LayananMati() => 'Layanan lokasi mati. Aktifkan di pengaturan.',
        Galat(:final pesan) => pesan,
      };
}
