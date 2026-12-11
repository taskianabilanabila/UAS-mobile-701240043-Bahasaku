import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/kosakata_model.dart';
import '../providers/kosakata_provider.dart';
import '../widgets/kosakata_card.dart';
import 'tambah_kosakata_screen.dart';

class KamusScreen extends StatefulWidget {
  const KamusScreen({super.key});
  @override
  State<KamusScreen> createState() => _KamusScreenState();
}

class _KamusScreenState extends State<KamusScreen> {
  String query = '';

  Future<void> _delete(Kosakata item) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus kosakata?'),
        content: Text('Yakin ingin menghapus kata "${item.kata}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Hapus')),
        ],
      ),
    );
    if (yes == true && item.id != null && mounted) {
      await context.read<KosakataProvider>().remove(item.id!);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Kosakata berhasil dihapus.')));
    }
  }

  Future<void> _openForm([Kosakata? item]) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => TambahKosakataScreen(item: item)));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<KosakataProvider>();
    final filtered = provider.items.where((e) =>
      e.kata.toLowerCase().contains(query.toLowerCase()) ||
      e.arti.toLowerCase().contains(query.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Kamus Bahasa Jambi')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Kata'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => query = v),
              decoration: InputDecoration(
                hintText: 'Cari kata atau arti...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFFFF5FB),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : provider.error != null
                    ? Center(child: Text(provider.error!))
                    : filtered.isEmpty
                        ? const Center(child: Text('Kosakata tidak ditemukan. Coba kata lain atau tambahkan kosakata baru.'))
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
                            itemCount: filtered.length,
                            itemBuilder: (_, i) {
                              final item = filtered[i];
                              return KosakataCard(
                                item: item,
                                showActions: true,
                                onEdit: () => _openForm(item),
                                onDelete: () => _delete(item),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}
