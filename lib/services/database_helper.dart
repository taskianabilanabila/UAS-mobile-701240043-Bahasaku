import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/kosakata_model.dart';

class DatabaseHelper {
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'bahasaku.db');
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE kosakata(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            kata TEXT NOT NULL,
            arti TEXT NOT NULL,
            kategori TEXT NOT NULL,
            contoh TEXT NOT NULL
          )
        ''');
        final batch = db.batch();
        for (final item in _contohAwal) {
          batch.insert('kosakata', item.toMap());
        }
        await batch.commit(noResult: true);
      },
    );
    return _database!;
  }

  Future<List<Kosakata>> getAll() async {
    final db = await database;
    final rows = await db.query('kosakata', orderBy: 'kata COLLATE NOCASE ASC');
    return rows.map(Kosakata.fromMap).toList();
  }

  Future<int> insert(Kosakata item) async {
    final db = await database;
    return db.insert('kosakata', item.toMap()..remove('id'));
  }

  Future<int> update(Kosakata item) async {
    final db = await database;
    return db.update(
      'kosakata',
      item.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await database;
    return db.delete('kosakata', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Kosakata>> search(String query) async {
    final db = await database;
    final rows = await db.query(
      'kosakata',
      where: 'kata LIKE ? OR arti LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'kata COLLATE NOCASE ASC',
    );
    return rows.map(Kosakata.fromMap).toList();
  }

  // Kosakata awal adalah contoh pembelajaran; verifikasi variasi lokal dengan penutur Jambi.
  static const List<Kosakata> _contohAwal = [
    Kosakata(kata: 'Kagek', arti: 'Nanti', kategori: 'Sehari-hari', contoh: 'Kagek kito pegi.',),
    Kosakata(kata: 'Nian', arti: 'Sangat / sekali', kategori: 'Sehari-hari', contoh: 'Bagus nian.',),
    Kosakata(kata: 'Dak', arti: 'Tidak', kategori: 'Sehari-hari', contoh: 'Aku dak tau.',),
    Kosakata(kata: 'Apo', arti: 'Apa', kategori: 'Kata tanya', contoh: 'Apo namo kau?',),
    Kosakata(kata: 'Dimano', arti: 'Di mana', kategori: 'Kata tanya', contoh: 'Rumah kau dimano?',),
    Kosakata(kata: 'Kau', arti: 'Kamu', kategori: 'Kata ganti', contoh: 'Kau nak kemano?',),
    Kosakata(kata: 'Aku', arti: 'Saya', kategori: 'Kata ganti', contoh: 'Aku dari Jambi.',),
    Kosakata(kata: 'Makan', arti: 'Makan', kategori: 'Kegiatan', contoh: 'Kito makan dulu.',),
    Kosakata(kata: 'Pegi', arti: 'Pergi', kategori: 'Kegiatan', contoh: 'Aku pegi ke pasar.',),
    Kosakata(kata: 'Lah', arti: 'Sudah (partikel dalam percakapan)', kategori: 'Sehari-hari', contoh: 'Lah siap.',),
  ];
}
