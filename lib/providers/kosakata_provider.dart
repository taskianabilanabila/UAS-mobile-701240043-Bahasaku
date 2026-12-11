import 'package:flutter/foundation.dart';
import '../models/kosakata_model.dart';
import '../services/database_helper.dart';

class KosakataProvider extends ChangeNotifier {
  final DatabaseHelper _db = DatabaseHelper.instance;
  List<Kosakata> _items = [];
  bool _isLoading = false;
  String? _error;

  List<Kosakata> get items => List.unmodifiable(_items);
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get total => _items.length;

  Future<void> loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _db.getAll();
    } catch (e) {
      _error = 'Data gagal dimuat. Periksa kembali penyimpanan aplikasi.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<Kosakata>> search(String query) => _db.search(query);

  Future<bool> add(Kosakata item) async {
    try {
      await _db.insert(item);
      await loadData();
      return true;
    } catch (e) {
      _error = 'Kosakata gagal ditambahkan.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> edit(Kosakata item) async {
    try {
      await _db.update(item);
      await loadData();
      return true;
    } catch (e) {
      _error = 'Kosakata gagal diperbarui.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> remove(int id) async {
    try {
      await _db.delete(id);
      await loadData();
      return true;
    } catch (e) {
      _error = 'Kosakata gagal dihapus.';
      notifyListeners();
      return false;
    }
  }
}
