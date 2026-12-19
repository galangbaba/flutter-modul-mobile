import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_modul_perangkat_bergerak/modul_05/models/task.dart';

void main() {
  test('Task dapat dikonversi ke JSON dan dibaca kembali', () {
    const tugas = Task(
      id: '1',
      title: 'Belajar Flutter',
      course: 'PPB',
      createdAt: '2026-12-19',
      prioritas: 1,
    );

    final hasil = Task.fromJson(tugas.toJson());

    expect(hasil.id, '1');
    expect(hasil.title, 'Belajar Flutter');
    expect(hasil.course, 'PPB');
    expect(hasil.prioritas, 1);
    expect(hasil.done, isFalse);
  });
}
