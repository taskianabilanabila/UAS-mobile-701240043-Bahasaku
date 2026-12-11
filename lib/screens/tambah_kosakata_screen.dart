import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/kosakata_model.dart';
import '../providers/kosakata_provider.dart';

class TambahKosakataScreen extends StatefulWidget {
  final Kosakata? item;
  const TambahKosakataScreen({super.key, this.item});

  @override
  State<TambahKosakataScreen> createState() => _TambahKosakataScreenState();
}

class _TambahKosakataScreenState extends State<TambahKosakataScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _kata;
  late final TextEditingController _arti;
  late final TextEditingController _contoh;
  String _kategori = 'Sehari-hari';
  bool _saving = false;

  final List<String> _kategoriList = ['Sehari-hari', 'Kata tanya', 'Kata ganti', 'Kegiatan', 'Keluarga', 'Lainnya'];

  @override
  void initState() {
    super.initState();
    _kata = TextEditingController(text: widget.item?.kata ?? '');
    _arti = TextEditingController(text: widget.item?.arti ?? '');
    _contoh = TextEditingController(text: widget.item?.contoh ?? '');
    _kategori = widget.item?.kategori ?? 'Sehari-hari';
    if (!_kategoriList.contains(_kategori)) _kategori = 'Lainnya';
  }

  @override
  void dispose() {
    _kata.dispose();
    _arti.dispose();
    _contoh.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final item = Kosakata(
      id: widget.item?.id,
      kata: _kata.text.trim(),
      arti: _arti.text.trim(),
      kategori: _kategori,
      contoh: _contoh.text.trim(),
    );
    final provider = context.read<KosakataProvider>();
    final ok = widget.item == null ? await provider.add(item) : await provider.edit(item);
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(widget.item == null ? 'Kosakata ditambahkan.' : 'Kosakata diperbarui.')));
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Data gagal disimpan. Silakan coba lagi.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.item != null;
    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Edit Kosakata' : 'Tambah Kosakata')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Icon(Icons.library_add_rounded, size: 58, color: Color(0xFFB56BD4)),
              const SizedBox(height: 8),
              const Text('Lengkapi kosakata Bahasa Jambi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 22),
              TextFormField(
                controller: _kata,
                decoration: const InputDecoration(labelText: 'Kata Bahasa Jambi', prefixIcon: Icon(Icons.text_fields)),
                validator: (v) => v == null || v.trim().isEmpty ? 'Kata wajib diisi.' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _arti,
                decoration: const InputDecoration(labelText: 'Arti dalam Bahasa Indonesia', prefixIcon: Icon(Icons.translate)),
                validator: (v) => v == null || v.trim().isEmpty ? 'Arti wajib diisi.' : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _kategori,
                decoration: const InputDecoration(labelText: 'Kategori', prefixIcon: Icon(Icons.category_outlined)),
                items: _kategoriList.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(() => _kategori = v ?? 'Lainnya'),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _contoh,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Contoh kalimat (opsional)', prefixIcon: Icon(Icons.notes)),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _saving ? null : _save,
                  icon: _saving ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.save),
                  label: Text(_saving ? 'Menyimpan...' : 'Simpan Kosakata'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
