import 'hasil_pilih.dart';
import 'pemilihan_berkas.dart';
import 'pemilihan_foto.dart';
import 'service_lokasi.dart';

abstract interface class PerangkatLampiran {
  Future<HasilPilih> pilih(SumberLampiran sumber);
  Future<void> bukaPengaturan(HasilPilih hasil);
}

class PerangkatNyata implements PerangkatLampiran {
  final ServiceLokasi _lokasi;
  const PerangkatNyata([this._lokasi = const ServiceGeolocator()]);

  @override
  Future<HasilPilih> pilih(SumberLampiran sumber) => switch (sumber) {
        SumberLampiran.foto => pilihFoto(),
        SumberLampiran.berkas => pilihBerkas(),
        SumberLampiran.lokasi => pilihLokasi(_lokasi),
      };

  @override
  Future<void> bukaPengaturan(HasilPilih hasil) => switch (hasil) {
        LayananMati() => _lokasi.bukaPengaturanLokasi(),
        DitolakPermanen() => _lokasi.bukaPengaturanAplikasi(),
        Berhasil() || Dibatalkan() || Ditolak() || Galat() => Future.value(),
      };
}
