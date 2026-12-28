# Tugas Dart & Flutter - Pertemuan 1-2

**Nama:** Ega Setya Budi  
**NIM:** 241080200156  
**Prodi:** Teknik Informatika  

---

## 1. Latihan Dart (`latihan_dart.dart`)
Tugas 1 membuat class `Mahasiswa` dengan penerapan **Null Safety** (`String? catatan`) dan Named Parameters pada constructor.

### Kode Program (`latihan_dart.dart`)
```dart
class Mahasiswa {
  final String nim;
  final String nama;
  final String prodi;
  String? catatan; // Null Safety: Variabel nullable

  Mahasiswa({
    required this.nim,
    required this.nama,
    required this.prodi,
    this.catatan,
  });

  void perkenalan() {
    print('----------------------------------------');
    print('NIM     : $nim');
    print('Nama    : $nama');
    print('Prodi   : $prodi');

    // Operator Null-aware (??)
    print('Catatan : ${catatan ?? "Belum ada catatan."}');

    // Operator Safe Navigation (?.)
    print('Panjang Catatan: ${catatan?.length ?? 0} karakter');
    print('----------------------------------------');
  }
}

void main() {
  Mahasiswa mhs1 = Mahasiswa(
    nim: '241080200156',
    nama: 'Ega Setya Budi',
    prodi: 'Teknik Informatika',
  );

  mhs1.perkenalan();

  mhs1.catatan = 'Sangat aktif dalam praktikum Pemrograman Mobile.';
  mhs1.perkenalan();
}
```

### Cara Menjalankan:
```bash
dart run latihan_dart.dart
```

---

## 2. Modifikasi `project_pertama`
Tugas 2 mengubah identitas pada aplikasi Flutter `project_pertama` (`lib/main.dart`):
- **Nama:** `Ega Setya Budi`
- **NIM:** `241080200156`
- **Prodi:** `Teknik Informatika`
- **Theme Color (seedColor):** `Colors.teal`

### Kode pada `lib/main.dart`:
```dart
theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
  useMaterial3: true,
),
```

Card Profil:
```dart
const Text(
  'Ega Setya Budi',
  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
),
const SizedBox(height: 4),
Text(
  'NIM: 241080200156 | Teknik Informatika',
  style: TextStyle(
    fontSize: 14,
    color: colorScheme.onSurfaceVariant,
  ),
),
```

---

## 3. Uji Interaksi & Diagram Widget Tree

### Uji Interaksi:
1. **Klik Tombol Jempol (FAB - FloatingActionButton)**:
   - Memanggil `_tambahApresiasi()` yang mengeksekusi `setState(() { _jumlahLike++; });`.
   - Mengubah nilai `_jumlahLike` dari `0` menjadi `1`, `2`, dst., dan merender ulang tampilan widget `Text('Jumlah Apresiasi: $_jumlahLike')`.
2. **Klik Tombol Reset (IconButton di AppBar)**:
   - Memanggil `_resetApresiasi()` yang mengeksekusi `setState(() { _jumlahLike = 0; });`.
   - Mengembalikan nilai `_jumlahLike` ke `0` dan memperbarui tampilan UI kembali ke kondisi semula.

### Diagram Widget Tree `HalamanProfil`:

```mermaid
graph TD
    ProjectPertamaApp --> MaterialApp
    MaterialApp --> HalamanProfil
    HalamanProfil --> Scaffold
    
    Scaffold -->|appBar| AppBar
    AppBar -->|title| TextAppBar["Text('Profil Mahasiswa')"]
    AppBar -->|actions| IconButtonReset["IconButton(Icon: Icons.refresh)"]
    
    Scaffold -->|drawer| Drawer
    Drawer --> ListView
    ListView --> DrawerHeader
    DrawerHeader --> ColumnDrawer["Column"]
    ColumnDrawer --> IconDash["Icon(Icons.flutter_dash)"]
    ColumnDrawer --> TextHeader1["Text('Pemrograman Mobile')"]
    ColumnDrawer --> TextHeader2["Text('Project Pertama Flutter')"]
    ListView --> ListTile1["ListTile('Profil Mahasiswa')"]
    ListView --> ListTile2["ListTile('Tentang Aplikasi')"]
    
    Scaffold -->|body| Center
    Center --> PaddingBody["Padding(24.0)"]
    PaddingBody --> Card
    Card --> PaddingCard["Padding(horizontal: 32, vertical: 28)"]
    PaddingCard --> ColumnCard["Column"]
    ColumnCard --> CircleAvatar
    CircleAvatar --> IconPerson["Icon(Icons.person)"]
    ColumnCard --> SizedBox1["SizedBox(height: 16)"]
    ColumnCard --> TextNama["Text('Ega Setya Budi')"]
    ColumnCard --> SizedBox2["SizedBox(height: 4)"]
    ColumnCard --> TextNimProdi["Text('NIM: 241080200156 | Teknik Informatika')"]
    ColumnCard --> SizedBox3["SizedBox(height: 20)"]
    ColumnCard --> ContainerLike["Container"]
    ContainerLike --> TextLike["Text('Jumlah Apresiasi: $_jumlahLike')"]
    
    Scaffold -->|floatingActionButton| FAB["FloatingActionButton(Icon: Icons.thumb_up)"]
```

#### Diagram Widget Tree (ASCII):
```text
ProjectPertamaApp
└── MaterialApp
    └── HalamanProfil (StatefulWidget)
        └── Scaffold
            ├── appBar: AppBar
            │   ├── title: Text ('Profil Mahasiswa')
            │   └── actions: [ IconButton (Icon: Icons.refresh -> _resetApresiasi) ]
            ├── drawer: Drawer
            │   └── ListView
            │       ├── DrawerHeader
            │       │   └── Column [ Icon(flutter_dash), Text('Pemrograman Mobile'), Text('Project Pertama Flutter') ]
            │       ├── ListTile ('Profil Mahasiswa')
            │       └── ListTile ('Tentang Aplikasi')
            ├── body: Center
            │   └── Padding (24.0)
            │       └── Card
            │           └── Padding (symmetric 32x28)
            │               └── Column
            │                   ├── CircleAvatar (Icon: Icons.person)
            │                   ├── SizedBox (height: 16)
            │                   ├── Text ('Ega Setya Budi')
            │                   ├── SizedBox (height: 4)
            │                   ├── Text ('NIM: 241080200156 | Teknik Informatika')
            │                   ├── SizedBox (height: 20)
            │                   └── Container
            │                       └── Text ('Jumlah Apresiasi: $_jumlahLike')
            └── floatingActionButton: FloatingActionButton (Icon: Icons.thumb_up -> _tambahApresiasi)
```
