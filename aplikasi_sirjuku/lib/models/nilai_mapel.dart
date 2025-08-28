class NilaiMapel {
  final int matematika;
  final int biologi;
  final int fisika;
  final int kimia;
  final int bahasaInggris;
  final int bahasaIndonesia;
  final int sejarah;
  final int ekonomi;
  final int geografi;
  final int pkn;
  final int sosiologi;

  NilaiMapel({
    required this.matematika,
    required this.biologi,
    required this.fisika,
    required this.kimia,
    required this.bahasaInggris,
    required this.bahasaIndonesia,
    required this.sejarah,
    required this.ekonomi,
    required this.geografi,
    required this.pkn,
    required this.sosiologi,
  });

  // Getter opsional (jika ingin akses seperti method)
  int getNilaiMatematika() => matematika;
  int getNilaiBiologi() => biologi;
  int getNilaiFisika() => fisika;
  int getNilaiKimia() => kimia;
  int getNilaiBhsInggris() => bahasaInggris;
  int getNilaiBhsIndonesia() => bahasaIndonesia;
  int getNilaiSejarah() => sejarah;
  int getNilaiEkonomi() => ekonomi;
  int getNilaiGeografi() => geografi;
  int getNilaiPKN() => pkn;
  int getNilaiSosiologi() => sosiologi;
}
