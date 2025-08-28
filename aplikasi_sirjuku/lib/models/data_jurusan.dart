class Jurusan {
  final String id;
  final String namaJurusan;
  final String deskripsiJurusan;
  final String gambarBase64;

  Jurusan({
    required this.id,
    required this.namaJurusan,
    required this.deskripsiJurusan,
    required this.gambarBase64,
  });

  Map<String, dynamic> toMap() {
    return {
      'namaJurusan': namaJurusan,
      'deskripsiJurusan': deskripsiJurusan,
      'gambarJurusan': gambarBase64,
    };
  }

  factory Jurusan.fromMap(Map<String, dynamic> map, String id) {
    return Jurusan(
      id: id,
      namaJurusan: map['namaJurusan'] as String? ?? '',
      deskripsiJurusan: map['deskripsiJurusan'] as String? ?? '',
      gambarBase64: map['gambarJurusan'] as String? ?? '',
    );
  }

  Jurusan copyWith({
    String? id,
    String? namaJurusan,
    String? deskripsiJurusan,
    String? gambarBase64,
  }) {
    return Jurusan(
      id: id ?? this.id,
      namaJurusan: namaJurusan ?? this.namaJurusan,
      deskripsiJurusan: deskripsiJurusan ?? this.deskripsiJurusan,
      gambarBase64: gambarBase64 ?? this.gambarBase64,
    );
  }

  @override
  String toString() {
    return 'Jurusan(id: $id, nama: $namaJurusan)';
  }
}

