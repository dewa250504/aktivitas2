import 'package:flutter/material.dart';

class HalamanHome extends StatelessWidget {
  // Ubah tipe fungsinya agar bisa membawa pesan teks (String)
  final Function(String) onKotakDitekan;

  const HalamanHome({super.key, required this.onKotakDitekan});

  @override
  Widget build(BuildContext context) {
    final List<String> daftarPoster = [
      'assets/images/movie1.png',
      'assets/images/movie2.png',
      'assets/images/movie3.png',
      'assets/images/movie4.png',
      'assets/images/movie5.png',
      'assets/images/movie6.png',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('PRAKTIKUM PAB', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.builder(
          itemCount: daftarPoster.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                // Saat diklik, kirimkan alamat gambar ke main.dart
                onKotakDitekan(daftarPoster[index]);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage(daftarPoster[index]), 
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 5, offset: const Offset(0, 3))
                  ]
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}