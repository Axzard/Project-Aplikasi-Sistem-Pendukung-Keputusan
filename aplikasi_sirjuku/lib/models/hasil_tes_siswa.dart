class HasilTesSiswa {
  final DateTime tanggalTes;
  final String rekomendasiJurusan;

  HasilTesSiswa({
    required this.tanggalTes,
    required this.rekomendasiJurusan,
  });

  DateTime getTanggalTes() => tanggalTes;
  String getRekomendasiJurusan() => rekomendasiJurusan;
}
