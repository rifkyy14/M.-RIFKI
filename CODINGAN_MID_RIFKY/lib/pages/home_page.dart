import 'package:flutter/material.dart';
import 'package:pertemuan_7/models/makanan.dart';
import 'package:pertemuan_7/widgets/home_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Data makanan khas Indonesia yang terorganisir
  static final List<Makanan> makanan = [
    Makanan(
      name: "Sinonggi",
      imageUrl: "assets/gambar1.jpeg",
      description: "Makanan tradisional khas Sulawesi Selatan berbahan dasar beras ketan yang dikukus dengan santan kelapa. Memiliki tekstur kenyal dan rasa manis gurih yang khas, sering disajikan sebagai camilan atau makanan penutup.",
    ),
    Makanan(
      name: "Pisang Epe",
      imageUrl: "assets/gambar2.jpeg",
      description: "Kuliner khas Makassar berupa pisang kepok yang dipanggang dan ditekan hingga pipih, kemudian disiram dengan gula merah cair dan kelapa parut. Rasanya manis dengan aroma pisang yang harum dan tekstur yang unik.",
    ),
    Makanan(
      name: "Sate Gogos Pokea",
      imageUrl: "assets/gambar3.jpeg",
      description: "Sate khas Sulawesi Tenggara yang menggunakan kerang pokea sebagai bahan utama. Kerang pokea memiliki rasa yang segar dan gurih, dipanggang dengan bumbu rempah tradisional yang memberikan cita rasa yang khas.",
    ),
    Makanan(
      name: "Bagea",
      imageUrl: "assets/gambar4.jpeg",
      description: "Kue tradisional khas Ternate dan Tidore berbahan dasar tepung sagu dengan tambahan kenari dan rempah-rempah. Teksturnya keras namun akan lumer di mulut, memiliki rasa manis dengan aroma kenari yang harum.",
    ),
    Makanan(
      name: "Boiku",
      imageUrl: "assets/gambar5.jpg",
      description: "Makanan tradisional khas Maluku berbahan dasar ubi kayu yang diparut dan dicampur dengan kelapa parut, kemudian dibungkus daun pisang dan dikukus. Rasanya manis alami dengan tekstur yang lembut dan kenyal.",
    ),
    Makanan(
      name: "Lapa-lapa",
      imageUrl: "assets/gambar6.jpg",
      description: "Kue tradisional khas Sulawesi Utara berbahan dasar tepung beras dan santan kelapa yang dikukus dalam cetakan bambu. Memiliki tekstur kenyal dan rasa gurih manis, sering disajikan dengan gula aren cair.",
    ),
    Makanan(
      name: "Abon Ikan Marlin",
      imageUrl: "assets/gambar7.jpg",
      description: "Olahan ikan marlin khas daerah pesisir yang diolah menjadi abon dengan bumbu rempah pilihan. Memiliki tekstur yang halus dan rasa gurih yang kuat, cocok sebagai lauk atau camilan dengan nasi hangat.",
    ),
    Makanan(
      name: "Keripik Mete",
      imageUrl: "assets/gambar8.jpeg",
      description: "Camilan khas Indonesia Timur yang terbuat dari kacang mete pilihan yang digoreng hingga renyah. Memiliki rasa gurih dan tekstur yang krispy, sering dijadikan oleh-oleh khas daerah penghasil mete.",
    ),
    Makanan(
      name: "Kabuto",
      imageUrl: "assets/gambar9.jpg",
      description: "Makanan tradisional khas Sulawesi berbahan dasar jagung yang ditumbuk halus dan dicampur dengan kelapa parut, kemudian dibentuk dan dikukus. Rasanya manis alami dengan tekstur yang padat dan mengenyangkan.",
    ),
    Makanan(
      name: "Kasoami",
      imageUrl: "assets/gambar10.jpg",
      description: "Hidangan tradisional khas Sulawesi Tengah berupa campuran sayuran segar dengan bumbu kacang yang kaya rempah. Memiliki rasa segar dan gurih, sering disajikan sebagai lalapan atau salad tradisional.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galeri Makanan Nusantara'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: makanan.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: HomeCard(makanan: makanan[index]),
            );
          },
        ),
      ),
    );
  }
}
