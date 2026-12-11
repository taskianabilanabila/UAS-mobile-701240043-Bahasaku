import 'package:flutter_test/flutter_test.dart';
import 'package:bahasaku/models/kosakata_model.dart';

void main() {
  test('Kosakata dapat dikonversi ke Map dan kembali', () {
    const original = Kosakata(
      id: 1,
      kata: 'Kagek',
      arti: 'Nanti',
      kategori: 'Sehari-hari',
      contoh: 'Kagek kito pegi.',
    );

    final restored = Kosakata.fromMap(original.toMap());

    expect(restored.id, 1);
    expect(restored.kata, 'Kagek');
    expect(restored.arti, 'Nanti');
    expect(restored.kategori, 'Sehari-hari');
    expect(restored.contoh, 'Kagek kito pegi.');
  });
}
