import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/kosakata_provider.dart';
import '../widgets/kosakata_card.dart';

class MateriScreen extends StatelessWidget {
  const MateriScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = context.watch<KosakataProvider>().items;
    return Scaffold(
      appBar: AppBar(title: const Text('Materi Belajar')),
      body: data.isEmpty
          ? const Center(child: Text('Belum ada materi. Tambahkan kosakata melalui menu Kamus.'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFF4DDF0), Color(0xFFE9DFFF)]),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Text('Ayo kenali kosakata Bahasa Jambi! Baca kata, arti, dan contoh penggunaannya.',
                      style: TextStyle(color: Color(0xFF663477), fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 14),
                for (final item in data) KosakataCard(item: item),
              ],
            ),
    );
  }
}
