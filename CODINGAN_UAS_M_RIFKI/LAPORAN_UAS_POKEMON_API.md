# LAPORAN UJIAN AKHIR SEMESTER
## Pengembangan Aplikasi Mobile Flutter Menggunakan Pokemon REST API

**Disusun Oleh:**  
M Riki  
22221002  

**PROGRAM STUDI SISTEM DAN TEKNOLOGI INFORMASI**  
**FAKULTAS TEKNIK**  
**UNIVERSITAS MUHAMMADIYAH KENDARI**  
**2026**

---

## KATA PENGANTAR

Puji syukur kehadirat Allah SWT atas segala rahmat dan karunia-Nya sehingga penulis dapat menyelesaikan laporan Ujian Akhir Semester (UAS) yang berjudul "Pengembangan Aplikasi Mobile Flutter Menggunakan Pokemon REST API" dengan baik dan tepat waktu.

Laporan ini disusun sebagai salah satu syarat untuk memenuhi penilaian Ujian Akhir Semester pada mata kuliah Pengembangan Aplikasi Mobile. Dalam laporan ini dibahas pengembangan aplikasi Flutter yang memanfaatkan Pokemon REST API sebagai sumber data, dengan penambahan fitur halaman detail serta penggunaan API yang berbeda dari tugas sebelumnya.

Penulis menyadari bahwa dalam penyusunan laporan ini masih terdapat keterbatasan dan kekurangan, baik dari segi penulisan maupun penyajian materi. Oleh karena itu, penulis mengharapkan kritik dan saran yang bersifat membangun demi perbaikan di masa yang akan datang.

Akhir kata, penulis berharap laporan ini dapat memberikan manfaat dan menambah wawasan, khususnya dalam pengembangan aplikasi mobile menggunakan Flutter dan Pokemon REST API.

Kendari, Januari 2026

**Penulis**  
M Riki

---

## BAB 1 PENDAHULUAN

### 1.1 Latar Belakang

Perkembangan teknologi informasi khususnya pada bidang aplikasi mobile mengalami kemajuan yang sangat pesat. Aplikasi mobile saat ini tidak hanya digunakan sebagai media informasi statis, tetapi juga mampu menyajikan data secara dinamis melalui koneksi internet. Salah satu teknologi yang banyak digunakan untuk memenuhi kebutuhan tersebut adalah REST API (Representational State Transfer Application Programming Interface).

REST API memungkinkan aplikasi mobile untuk mengambil dan menampilkan data dari server secara real-time dengan menggunakan protokol HTTP. Dalam pengembangan aplikasi mobile modern, REST API berperan penting sebagai penghubung antara aplikasi client dengan sumber data yang berada di server.

Flutter merupakan framework pengembangan aplikasi mobile berbasis bahasa pemrograman Dart yang dikembangkan oleh Google. Flutter mendukung pengembangan aplikasi lintas platform, sehingga satu basis kode dapat digunakan untuk membangun aplikasi Android maupun iOS. Selain itu, Flutter memiliki performa yang baik serta kemudahan dalam membangun antarmuka pengguna.

Pada tugas praktikum sebelumnya, telah dibuat sebuah aplikasi Flutter yang mengimplementasikan REST API menggunakan DummyJSON Users API untuk menampilkan data pengguna dalam bentuk daftar. Namun, aplikasi tersebut masih memiliki keterbatasan, yaitu belum tersedianya halaman detail untuk menampilkan informasi secara lebih lengkap, serta penggunaan API yang masih terbatas pada satu sumber data.

Oleh karena itu, pada tugas Ujian Akhir Semester (UAS) ini dilakukan pengembangan lanjutan terhadap aplikasi tersebut. Pengembangan dilakukan dengan mengganti sumber REST API yang digunakan dari DummyJSON Users API menjadi Pokemon API (PokeAPI) serta menambahkan fitur halaman detail. Pokemon API dipilih karena menyediakan data yang kaya dan terstruktur dengan baik, serta memiliki dokumentasi yang lengkap. Pengembangan ini bertujuan untuk meningkatkan fungsionalitas aplikasi sekaligus memperdalam pemahaman mahasiswa dalam penggunaan REST API, pengolahan data JSON, dan navigasi antar halaman pada Flutter.

### 1.2 Rumusan Masalah

Berdasarkan latar belakang yang telah dijelaskan, maka rumusan masalah dalam tugas UAS ini adalah sebagai berikut:

1. Bagaimana cara mengembangkan aplikasi Flutter dari tugas sebelumnya yang menggunakan REST API DummyJSON Users?
2. Bagaimana cara mengganti sumber REST API dengan Pokemon API pada aplikasi Flutter?
3. Bagaimana cara menambahkan halaman detail untuk menampilkan informasi Pokemon secara lebih lengkap?
4. Bagaimana cara menampilkan data Pokemon dari REST API ke dalam aplikasi Flutter secara dinamis?

### 1.3 Tujuan

Tujuan dari pelaksanaan tugas Ujian Akhir Semester (UAS) ini adalah:

1. Mengembangkan aplikasi Flutter dari tugas sebelumnya yang menggunakan REST API DummyJSON Users
2. Mengganti sumber REST API dengan Pokemon API sebagai bentuk pengembangan aplikasi
3. Menambahkan fitur halaman detail (detail page) untuk menampilkan informasi Pokemon secara lengkap
4. Menerapkan navigasi antar halaman menggunakan Navigator
5. Meningkatkan pemahaman dalam pengolahan data JSON dan penggunaan REST API pada Flutter dengan struktur data yang lebih kompleks

---

## BAB 2 LANDASAN TEORI

### 2.1 Flutter

Flutter adalah framework open-source yang dikembangkan oleh Google untuk membangun aplikasi mobile lintas platform. Flutter memungkinkan pengembang untuk membuat aplikasi Android dan iOS dengan satu basis kode menggunakan bahasa pemrograman Dart. Flutter menggunakan konsep widget sebagai komponen utama dalam membangun antarmuka pengguna.

Keunggulan Flutter antara lain adalah performa yang mendekati aplikasi native, kemudahan dalam pembuatan antarmuka, serta dukungan komunitas yang luas. Oleh karena itu, Flutter banyak digunakan dalam pengembangan aplikasi mobile modern.

### 2.2 Bahasa Pemrograman Dart

Dart adalah bahasa pemrograman yang digunakan dalam pengembangan aplikasi Flutter. Dart mendukung pemrograman berorientasi objek dan memiliki fitur asynchronous seperti async dan await yang sangat berguna dalam pengolahan data dari REST API.

Penggunaan Dart memudahkan pengembang dalam mengelola data, membuat model, serta membangun logika aplikasi secara terstruktur.

### 2.3 REST API

REST API (Representational State Transfer Application Programming Interface) merupakan layanan web yang digunakan untuk pertukaran data antara client dan server. REST API menggunakan protokol HTTP dan biasanya menyediakan beberapa metode seperti GET, POST, PUT, dan DELETE.

Pada aplikasi ini, REST API digunakan untuk mengambil data dari server menggunakan metode GET. Data yang diterima kemudian diolah dan ditampilkan pada aplikasi Flutter.

### 2.4 Pokemon API (PokeAPI)

Pokemon API atau PokeAPI adalah REST API gratis yang menyediakan data lengkap tentang Pokemon. API ini menyediakan informasi seperti nama Pokemon, tipe, statistik, gambar, dan berbagai data lainnya. PokeAPI memiliki struktur data yang kompleks dan hierarkis, sehingga cocok untuk pembelajaran pengolahan data JSON yang lebih advanced.

PokeAPI menggunakan endpoint yang berbeda untuk mendapatkan list Pokemon dan detail Pokemon, sehingga memerlukan multiple HTTP requests untuk mendapatkan data lengkap.

### 2.5 HTTP

HTTP (Hypertext Transfer Protocol) adalah protokol komunikasi yang digunakan untuk mengirim dan menerima data melalui jaringan internet. Dalam implementasi REST API, HTTP berfungsi sebagai media komunikasi antara aplikasi Flutter dan server API.

Setiap permintaan HTTP akan menghasilkan respon berupa status kode dan data. Status kode digunakan untuk mengetahui apakah permintaan berhasil atau tidak.

### 2.6 JSON

JSON (JavaScript Object Notation) merupakan format pertukaran data yang ringan dan mudah dibaca. JSON sering digunakan pada REST API karena strukturnya yang sederhana dan mudah diolah oleh berbagai bahasa pemrograman, termasuk Dart.

Data JSON yang diterima dari Pokemon API memiliki struktur yang lebih kompleks dibandingkan API sederhana, dengan nested objects dan arrays yang memerlukan parsing yang lebih teliti.

### 2.7 Navigasi pada Flutter

Navigasi pada Flutter digunakan untuk berpindah antar halaman dalam aplikasi. Navigasi dilakukan menggunakan Navigator dan MaterialPageRoute. Pada aplikasi ini, navigasi digunakan untuk berpindah dari halaman daftar Pokemon ke halaman detail Pokemon.

---

## BAB 3 ALAT DAN BAHAN

### 3.1 Software

#### 3.1.1 Laptop Acer Aspire 5
Perangkat laptop yang digunakan sebagai media utama dalam proses pengembangan aplikasi Flutter. Laptop berfungsi untuk menulis kode program, menjalankan emulator, serta melakukan pengujian aplikasi.

#### 3.1.2 Flutter SDK
Flutter SDK yang digunakan sebagai framework utama dalam pengembangan aplikasi mobile. Flutter SDK menyediakan berbagai library dan tools yang dibutuhkan untuk membangun aplikasi berbasis Flutter.

#### 3.1.3 Visual Studio Code / Android Studio
Editor kode Visual Studio Code atau Android Studio yang digunakan untuk menulis, mengedit, dan menjalankan kode program Flutter selama proses pengembangan aplikasi.

#### 3.1.4 Emulator Android/Web
Emulator Android atau tampilan web yang digunakan untuk menjalankan dan menguji aplikasi Flutter tanpa harus menggunakan perangkat fisik secara langsung.

### 3.2 Library yang Digunakan

- Package `http` untuk melakukan HTTP request ke Pokemon API
- Package `flutter/material.dart` untuk komponen UI Material Design

### 3.3 API yang Digunakan

API yang digunakan pada praktikum ini adalah **Pokemon API (PokeAPI)**.

**Endpoint API:**
- List Pokemon: `https://pokeapi.co/api/v2/pokemon?limit=20`
- Detail Pokemon: `https://pokeapi.co/api/v2/pokemon/{id}`

API ini menyediakan data Pokemon dalam format JSON yang berisi informasi seperti ID, nama, tipe, gambar sprites, dan berbagai data Pokemon lainnya. Pokemon API memiliki struktur data yang lebih kompleks dibandingkan API sederhana, dengan nested objects untuk sprites, types, dan abilities.

---

## BAB 4 HASIL DAN PEMBAHASAN

### 4.1 Hasil Implementasi Sistem

Pada bab ini dibahas hasil dari implementasi aplikasi Flutter berbasis Pokemon REST API yang telah dikembangkan. Aplikasi ini merupakan pengembangan dari tugas sebelumnya yang menggunakan DummyJSON Users API, dengan penggantian sumber data menjadi Pokemon API serta penambahan fitur halaman detail.

Aplikasi berhasil dijalankan pada emulator Android dan mampu menampilkan data Pokemon dari REST API secara dinamis. Perubahan utama meliputi:
- Penggantian endpoint API dari DummyJSON ke Pokemon API
- Penyesuaian model data untuk struktur Pokemon
- Implementasi multiple HTTP requests untuk mendapatkan detail Pokemon
- Penyesuaian UI labels dari "Users" menjadi "Pokemon"

### 4.2 Tampilan Halaman Utama Aplikasi

Halaman utama aplikasi menampilkan daftar Pokemon yang diperoleh dari Pokemon REST API. Data ditampilkan dalam bentuk list menggunakan widget ListView dan Card. Setiap item menampilkan gambar Pokemon, nama Pokemon, serta tipe Pokemon.

Aplikasi menampilkan 20 Pokemon pertama dengan informasi:
- **Gambar**: Sprite Pokemon dari official artwork
- **Nama**: Nama Pokemon (contoh: Bulbasaur, Ivysaur, Venusaur)
- **Tipe**: Tipe utama Pokemon (contoh: grass, fire, water)

### 4.3 Proses Pengambilan Data dari Pokemon API

Pengambilan data dilakukan menggunakan package http pada Flutter dengan proses dua tahap:

1. **Tahap Pertama**: Mengambil list Pokemon dari endpoint `/pokemon?limit=20`
2. **Tahap Kedua**: Untuk setiap Pokemon dalam list, mengambil detail lengkap dari endpoint individual

```dart
Future<List<Character>> getCharacter() async {
  try {
    // Ambil list Pokemon dengan limit 20
    final response = await http.get(Uri.parse('$_baseUrl?limit=20'));
    
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List results = jsonData['results'];
      
      // Ambil detail setiap Pokemon
      List<Character> characters = [];
      
      for (int i = 0; i < results.length; i++) {
        final pokemonUrl = results[i]['url'];
        final detailResponse = await http.get(Uri.parse(pokemonUrl));
        
        if (detailResponse.statusCode == 200) {
          final pokemonData = json.decode(detailResponse.body);
          characters.add(Character.fromJson(pokemonData));
        }
      }
      
      return characters;
    }
  } catch (e) {
    throw Exception("Gagal mengambil data Pokemon: $e");
  }
}
```

### 4.4 Implementasi Model Data Pokemon

Model data disesuaikan untuk memetakan struktur JSON Pokemon API yang lebih kompleks. Penyesuaian utama meliputi:

```dart
factory Character.fromJson(Map<String, dynamic> data) {
  return Character(
    id: data["id"],
    name: data["name"],
    gender: data["types"] != null && data["types"].isNotEmpty 
        ? data["types"][0]["type"]["name"] 
        : "unknown",
    imageUrl: data["sprites"]["other"]["official-artwork"]["front_default"] ?? 
              data["sprites"]["front_default"] ?? 
              "https://via.placeholder.com/150",
  );
}
```

**Pemetaan Field:**
- `id`: Langsung dari field `id` Pokemon
- `name`: Langsung dari field `name` Pokemon  
- `gender` → `type`: Mengambil tipe pertama dari array `types`
- `imageUrl`: Mengambil gambar berkualitas tinggi dari `sprites.other.official-artwork.front_default`

### 4.5 Implementasi Halaman Detail Pokemon

Halaman detail menampilkan informasi Pokemon secara lebih lengkap setelah pengguna memilih salah satu Pokemon dari halaman utama. Informasi yang ditampilkan meliputi:

- **Gambar Pokemon**: Gambar berkualitas tinggi dari official artwork
- **Nama Pokemon**: Nama lengkap Pokemon
- **Tipe Pokemon**: Tipe utama Pokemon (grass, fire, water, dll)

Navigasi dari halaman utama ke halaman detail dilakukan menggunakan `Navigator.push` dengan membawa data Pokemon yang dipilih.

### 4.6 Perbedaan dengan Implementasi Sebelumnya

Beberapa perbedaan utama dari implementasi sebelumnya:

1. **Kompleksitas API**: Pokemon API memiliki struktur data yang lebih kompleks dengan nested objects
2. **Multiple Requests**: Memerlukan dua tahap request untuk mendapatkan data lengkap
3. **Data Mapping**: Penyesuaian mapping dari struktur users ke struktur Pokemon
4. **Error Handling**: Penambahan fallback untuk gambar dan tipe Pokemon
5. **UI Labels**: Penyesuaian label dari "Users List" menjadi "Pokemon List" dan "gender" menjadi "Type"

Berdasarkan hasil implementasi yang telah dilakukan, aplikasi Flutter berbasis Pokemon REST API ini telah berhasil memenuhi tujuan dari tugas UAS. Aplikasi mampu mengambil data dari Pokemon API yang memiliki struktur lebih kompleks, serta menampilkan data tersebut dalam bentuk daftar dan halaman detail.

---

## BAB 5 PENUTUP

### 5.1 Kesimpulan

Berdasarkan hasil perancangan, implementasi, dan pembahasan yang telah dilakukan pada pengembangan aplikasi Flutter berbasis Pokemon REST API ini, maka dapat disimpulkan beberapa hal sebagai berikut:

1. **Aplikasi Flutter berhasil dikembangkan** dari tugas sebelumnya yang menggunakan DummyJSON Users API dengan mengganti sumber REST API menggunakan Pokemon API (PokeAPI).

2. **Aplikasi mampu mengambil dan menampilkan data Pokemon** dari REST API secara dinamis menggunakan metode HTTP GET dengan implementasi multiple requests untuk mendapatkan data detail.

3. **Data JSON Pokemon yang kompleks** berhasil diolah dan dikonversi menjadi object Dart menggunakan model data yang disesuaikan dengan struktur Pokemon API.

4. **Penambahan halaman detail Pokemon** berhasil diimplementasikan sehingga pengguna dapat melihat informasi Pokemon secara lebih lengkap dengan gambar berkualitas tinggi.

5. **Navigasi antar halaman** pada aplikasi Flutter berhasil diterapkan menggunakan Navigator dan MaterialPageRoute untuk berpindah dari daftar Pokemon ke detail Pokemon.

6. **Peningkatan kompleksitas pengolahan data** tercapai dengan berhasil menangani struktur JSON yang lebih kompleks dari Pokemon API dibandingkan dengan API sederhana sebelumnya.

### 5.2 Saran

Untuk pengembangan lebih lanjut, disarankan untuk:

1. Menambahkan fitur pencarian Pokemon berdasarkan nama atau tipe
2. Implementasi pagination untuk menampilkan lebih banyak Pokemon
3. Menambahkan informasi Pokemon yang lebih detail seperti abilities, stats, dan evolution chain
4. Implementasi caching untuk meningkatkan performa aplikasi
5. Menambahkan fitur favorit Pokemon

Dengan demikian, tujuan dari tugas Ujian Akhir Semester (UAS) ini telah tercapai sesuai dengan yang diharapkan, dengan peningkatan pemahaman dalam penggunaan REST API yang lebih kompleks dan pengolahan data JSON yang lebih advanced.