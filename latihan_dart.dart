/// Class Mahasiswa dengan penerapan Null Safety pada Dart.
/// Memiliki properti [nim], [nama], [prodi], dan [catatan] yang nullable (String?).
class Mahasiswa {
  final String nim;
  final String nama;
  final String prodi;
  String? catatan; // Null Safety: Variabel ini boleh bernilai null (String?)

  /// Constructor menggunakan Named Parameters (Ciri khas Dart / Flutter)
  Mahasiswa({
    required this.nim,
    required this.nama,
    required this.prodi,
    this.catatan,
  });

  /// Method untuk menampilkan data diri mahasiswa beserta catatan.
  void perkenalan() {
    print('----------------------------------------');
    print('NIM     : $nim');
    print('Nama    : $nama');
    print('Prodi   : $prodi');

    // Menggunakan Null-aware Operator (??) untuk menangani nilai null
    print('Catatan : ${catatan ?? "Belum ada catatan."}');

    // Menggunakan Safe Navigation Operator (?.) untuk menghindari Null Error
    print('Panjang Catatan: ${catatan?.length ?? 0} karakter');
    print('----------------------------------------');
  }
}

void main() {
  print('========================================');
  print('       LATIHAN DART - NULL SAFETY       ');
  print('========================================\n');

  // 1. Instansiasi Mahasiswa TANPA catatan (catatan bernilai null)
  print('1. Uji Coba Objek Mahasiswa dengan Catatan Null:');
  Mahasiswa mhs1 = Mahasiswa(
    nim: '241080200156',
    nama: 'Ega Setya Budi',
    prodi: 'Teknik Informatika',
  );

  mhs1.perkenalan();
  print('');

  // 2. Mengisi properti catatan (catatan bernilai String)
  print('2. Mengisi Catatan pada Objek Mahasiswa:');
  mhs1.catatan = 'Sangat aktif dalam praktikum Pemrograman Mobile.';
  mhs1.perkenalan();

  // 3. Demonstrasi Null Assertion Operator (!)
  if (mhs1.catatan != null) {
    print('\n[Demonstrasi Null Assertion (!)]:');
    print('Catatan (UPPERCASE): ${mhs1.catatan!.toUpperCase()}');
  }
}
