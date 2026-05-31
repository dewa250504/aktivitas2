import 'package:flutter/material.dart';

class HalamanProfile extends StatelessWidget {
  const HalamanProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PRAKTIKUM PAB', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[ 
            // Gambar Profil
            Image.asset(
              'assets/images/foto.png',
              width: 150,
              height: 250,
              fit: BoxFit.cover,
            ),
            
            const SizedBox(height: 20), // Tambahan jarak agar tidak menempel dengan gambar
            
            // Kumpulan Teks Identitas
            const Text('Dewangga Refastino', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text('NBI: 1462300037', style: TextStyle(fontSize: 18, color: Colors.grey)),
            const SizedBox(height: 5),
            const Text('Tugas Aktivitas 2', style: TextStyle(fontSize: 16, color: Colors.blueAccent)),
          ],
        ),
      ),
    );
  }
}