class Kosakata {
  final int? id;
  final String kata;
  final String arti;
  final String kategori;
  final String contoh;

  const Kosakata({
    this.id,
    required this.kata,
    required this.arti,
    required this.kategori,
    this.contoh = '',
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'kata': kata,
        'arti': arti,
        'kategori': kategori,
        'contoh': contoh,
      };

  factory Kosakata.fromMap(Map<String, dynamic> map) => Kosakata(
        id: map['id'] as int?,
        kata: map['kata'] as String,
        arti: map['arti'] as String,
        kategori: map['kategori'] as String,
        contoh: (map['contoh'] as String?) ?? '',
      );

  Kosakata copyWith({
    int? id,
    String? kata,
    String? arti,
    String? kategori,
    String? contoh,
  }) {
    return Kosakata(
      id: id ?? this.id,
      kata: kata ?? this.kata,
      arti: arti ?? this.arti,
      kategori: kategori ?? this.kategori,
      contoh: contoh ?? this.contoh,
    );
  }
}
