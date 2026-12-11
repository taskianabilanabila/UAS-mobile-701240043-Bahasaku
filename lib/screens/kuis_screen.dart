import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/kosakata_model.dart';
import '../providers/kosakata_provider.dart';

class KuisScreen extends StatefulWidget {
  const KuisScreen({super.key});
  @override
  State<KuisScreen> createState() => _KuisScreenState();
}

class _KuisScreenState extends State<KuisScreen> {
  int index = 0;
  int score = 0;
  int? selected;
  bool finished = false;

  List<Kosakata> _questions = [];

  void _answer(int choice) {
    if (selected != null) return;
    setState(() {
      selected = choice;
      if (_questions[index].arti == _options()[choice]) score++;
    });
  }

  List<String> _options() {
    final correct = _questions[index].arti;
    final others = _questions.where((e) => e.arti != correct).map((e) => e.arti).toList();
    final options = <String>[correct, ...others.take(3)];
    // Urutan pilihan tetap sederhana dan diacak secara deterministik berdasarkan indeks soal.
    if (options.length > 1) {
      final shift = index % options.length;
      return [...options.skip(shift), ...options.take(shift)];
    }
    return options;
  }

  void _next() {
    if (index + 1 >= _questions.length) {
      setState(() => finished = true);
    } else {
      setState(() {
        index++;
        selected = null;
      });
    }
  }

  void _restart() {
    setState(() {
      index = 0;
      score = 0;
      selected = null;
      finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final all = context.watch<KosakataProvider>().items;
    if (_questions.isEmpty && all.length >= 2) {
      _questions = List<Kosakata>.from(all.take(all.length > 5 ? 5 : all.length));
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Kuis Bahasa Jambi')),
      body: all.length < 2
          ? const Center(child: Padding(padding: EdgeInsets.all(24), child: Text('Tambahkan minimal 2 kosakata terlebih dahulu agar kuis dapat dimainkan.', textAlign: TextAlign.center)))
          : _questions.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : finished
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.emoji_events_rounded, size: 78, color: Color(0xFFE6A23C)),
                            const SizedBox(height: 12),
                            const Text('Kuis Selesai!', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                            Text('Skor kamu: ${((score / _questions.length) * 100).round()} / 100', style: const TextStyle(fontSize: 20, color: Color(0xFF8745A1))),
                            const SizedBox(height: 18),
                            FilledButton(onPressed: _restart, child: const Text('Ulangi Kuis')),
                          ],
                        ),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          LinearProgressIndicator(value: (index + 1) / _questions.length, color: const Color(0xFFB56BD4), backgroundColor: const Color(0xFFF2DFF7), minHeight: 8, borderRadius: BorderRadius.circular(20)),
                          const SizedBox(height: 18),
                          Text('Pertanyaan ${index + 1} dari ${_questions.length}', style: const TextStyle(color: Colors.black54)),
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFF3DDF2), Color(0xFFE9E0FF)]), borderRadius: BorderRadius.circular(22)),
                            child: Column(
                              children: [
                                const Text('Apa arti kata Bahasa Jambi berikut?', textAlign: TextAlign.center),
                                const SizedBox(height: 12),
                                Text(_questions[index].kata, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF713B83))),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          ..._options().asMap().entries.map((entry) {
                            final isChosen = selected == entry.key;
                            final isCorrect = entry.value == _questions[index].arti;
                            Color? bg;
                            if (selected != null && isCorrect) bg = const Color(0xFFDDF4E4);
                            if (isChosen && !isCorrect) bg = const Color(0xFFFFE0E0);
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: bg,
                                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
                                  side: BorderSide(color: bg == null ? const Color(0xFFE5C9EF) : Colors.transparent),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                ),
                                onPressed: () => _answer(entry.key),
                                child: Text(entry.value, style: const TextStyle(color: Color(0xFF563263))),
                              ),
                            );
                          }),
                          const Spacer(),
                          if (selected != null)
                            FilledButton(onPressed: _next, child: Text(index + 1 == _questions.length ? 'Lihat Hasil' : 'Pertanyaan Berikutnya')),
                        ],
                      ),
                    ),
    );
  }
}
