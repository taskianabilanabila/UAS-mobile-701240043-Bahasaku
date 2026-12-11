import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/kosakata_provider.dart';
import 'materi_screen.dart';
import 'kamus_screen.dart';
import 'kuis_screen.dart';
import 'profil_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final total = context.watch<KosakataProvider>().total;
    final menus = [
      _MenuData('Materi Belajar', 'Pelajari kata sehari-hari', Icons.menu_book_rounded, const Color(0xFFE9D7FF), const MateriScreen()),
      _MenuData('Kamus Daerah', 'Cari arti kosakata', Icons.translate_rounded, const Color(0xFFFFDDED), const KamusScreen()),
      _MenuData('Kuis Bahasa', 'Uji pemahamanmu', Icons.quiz_rounded, const Color(0xFFE2DCFF), const KuisScreen()),
      _MenuData('Profil Aplikasi', 'Tentang Bahasaku', Icons.person_rounded, const Color(0xFFFFE7D9), const ProfilScreen()),
    ];
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFE5F1), Color(0xFFF0E5FF), Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.auto_stories_rounded, color: Color(0xFF9B59B6), size: 28),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Halo, Sahabat Bahasa! 👋', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF663477))),
                          Text('Yuk, belajar Bahasa Jambi hari ini.', style: TextStyle(color: Colors.black54)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    gradient: const LinearGradient(colors: [Color(0xFFB56BD4), Color(0xFFE58AB8)]),
                    boxShadow: [BoxShadow(color: const Color(0xFFB56BD4).withOpacity(.22), blurRadius: 18, offset: const Offset(0, 8))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('BAHASAKU', style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                      const SizedBox(height: 6),
                      const Text(
  'Kenali Bahasa Daerah,\nLestarikan Budaya Kita.',
  style: TextStyle(
    color: Colors.white,
    fontSize: 16,
    height: 1.4,
  ),
),
                      const SizedBox(height: 18),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(.22), borderRadius: BorderRadius.circular(30)),
                        child: Text('$total kosakata tersedia', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                const Text('Mulai Belajar', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF663477))),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: menus.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.08,
                  ),
                  itemBuilder: (context, index) {
                    final menu = menus[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(22),
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => menu.page)),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0xFFF3D9EB))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(backgroundColor: menu.color, child: Icon(menu.icon, color: const Color(0xFF75418A))),
                            const SizedBox(height: 12),
                            Text(menu.title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF663477))),
                            const SizedBox(height: 4),
                            Text(menu.subtitle, style: const TextStyle(fontSize: 11, color: Colors.black54)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 18),
                const Center(child: Text('Belajar sedikit demi sedikit, budaya tetap hidup 💜', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuData {
  final String title, subtitle;
  final IconData icon;
  final Color color;
  final Widget page;
  _MenuData(this.title, this.subtitle, this.icon, this.color, this.page);
}
