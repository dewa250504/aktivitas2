import 'package:flutter/material.dart';
import 'halaman_home.dart';
import 'halaman_movie.dart';
import 'halaman_profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Aktivitas 2 PAB',
      theme: ThemeData(scaffoldBackgroundColor: Colors.grey.shade50),
      home: const NavigasiUtama(),
    );
  }
}

class NavigasiUtama extends StatefulWidget {
  const NavigasiUtama({super.key});

  @override
  State<NavigasiUtama> createState() => _NavigasiUtamaState();
}

class _NavigasiUtamaState extends State<NavigasiUtama> {
  int _selectedIndex = 0;
  
  // Variabel baru untuk menyimpan poster mana yang sedang aktif
  // Kita beri nilai default movie1 agar saat pertama kali buka tidak kosong
  String _posterPilihan = 'assets/images/movie1.png'; 

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> halaman = [
      HalamanHome(
        // Sekarang fungsi ini menerima alamat/path gambar dari kotak yang diklik
        onKotakDitekan: (String posterPath) {
          setState(() {
            _posterPilihan = posterPath; // Simpan poster yang diklik
            _selectedIndex = 1;          // Pindah ke tab Movie (index 1)
          });
        },
      ),
      // Kirim data poster yang tersimpan ke HalamanMovie
      HalamanMovie(posterPath: _posterPilihan),
      const HalamanProfile(),
    ];

    return Scaffold(
      body: halaman[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1E222D),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey.shade500,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 30), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.movie_creation, size: 30), label: 'Movie'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline, size: 30), label: 'Profile'),
        ],
      ),
    );
  }
}