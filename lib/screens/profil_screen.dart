import 'package:flutter/material.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const SizedBox(height: 18),
          const CircleAvatar(
            radius: 48,
            backgroundColor: Color(0xFFF0DDF8),
            child: Icon(Icons.auto_stories_rounded, size: 52, color: Color(0xFF9B59B6)),
          ),
          const SizedBox(height: 16),
          const Text('BAHASAKU', textAlign: TextAlign.center, style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900, color: Color(0xFF80439A))),
          const Text('Belajar Bahasa Daerah Jambi', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 24),
          const Text('Bahasaku merupakan aplikasi pembelajaran kosakata Bahasa Jambi yang dirancang untuk membantu pengguna mengenal kata, arti, dan contoh penggunaannya. Aplikasi ini juga menyediakan kamus yang dapat dikelola serta kuis sederhana untuk menguji pemahaman.', textAlign: TextAlign.justify, style: TextStyle(height: 1.6)),
          const SizedBox(height: 18),
          const Card(
            child: ListTile(
              leading: Icon(Icons.school_outlined, color: Color(0xFF9B59B6)),
              title: Text('Proyek UAS Pemrograman Mobile'),
              subtitle: Text('Flutter dan Dart'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.storage_rounded, color: Color(0xFF9B59B6)),
              title: Text('Penyimpanan Data'),
              subtitle: Text('SQLite lokal dengan Provider'),
            ),
          ),
          const SizedBox(height: 12),
          const Text('Catatan: kosakata merupakan data contoh pembelajaran dan dapat disesuaikan berdasarkan variasi Bahasa Jambi di daerah masing-masing.', style: TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }
}
