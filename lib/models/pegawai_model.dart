class Pegawai {
  final int id;
  final String nama;
  final String jabatan;
  final String telepon;
  final String alamat;

  Pegawai({
    required this.id,
    required this.nama,
    required this.jabatan,
    required this.telepon,
    required this.alamat,
  });

  factory Pegawai.fromJson(Map<String, dynamic> json) {
    return Pegawai(
      id: int.parse(json['id'].toString()),
      nama: json['nama'],
      jabatan: json['jabatan'],
      telepon: json['telepon'],
      alamat: json['alamat'],
    );
  }
}
