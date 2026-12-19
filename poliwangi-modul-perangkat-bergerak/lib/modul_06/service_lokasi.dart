import 'package:geolocator/geolocator.dart';
import 'hasil_pilih.dart';

abstract interface class ServiceLokasi {
  Future<HasilPilih> ambilLokasi();
  Future<void> bukaPengaturanLokasi();
  Future<void> bukaPengaturanAplikasi();
}

class ServiceGeolocator implements ServiceLokasi {
  const ServiceGeolocator();

  @override
  Future<HasilPilih> ambilLokasi() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return const LayananMati();
      }
      var izin = await Geolocator.checkPermission();
      if (izin == LocationPermission.denied) {
        izin = await Geolocator.requestPermission();
      }
      if (izin == LocationPermission.denied) return const Ditolak();
      if (izin == LocationPermission.deniedForever) {
        return const DitolakPermanen();
      }
      final posisi = await Geolocator.getCurrentPosition();
      return Berhasil('${posisi.latitude}, ${posisi.longitude}');
    } catch (error) {
      return Galat('Lokasi tidak dapat diambil: $error');
    }
  }

  @override
  Future<void> bukaPengaturanLokasi() async {
    await Geolocator.openLocationSettings();
  }

  @override
  Future<void> bukaPengaturanAplikasi() async {
    await Geolocator.openAppSettings();
  }
}

Future<HasilPilih> pilihLokasi(ServiceLokasi service) => service.ambilLokasi();
