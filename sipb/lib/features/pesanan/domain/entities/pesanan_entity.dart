import 'package:sipb/features/pesanan/data/model/pesanan_model.dart';

class PesananEntity {
  final int id;
  final String alamat;
  final String kota;
  final String kodePos;
  final PesananUserEntity user;
  final PesananBarangEntity barang;
  final String? statusPesanan;
  final String nama;
  final String email;
  final String noTelp;

  PesananEntity({
    required this.id,
    required this.alamat,
    required this.kodePos,
    required this.kota,
    required this.user,
    required this.barang,
    this.statusPesanan,
    required this.nama,
    required this.noTelp,
    required this.email,
  });
}

class PesananUserEntity {
  final int id;
  final String name;
  final String email;

  PesananUserEntity({
    required this.id,
    required this.name,
    required this.email,
  });
}

class PesananBarangEntity {
  final int id;
  final String namaBarang;
  final String image;
  final int harga;

  PesananBarangEntity({
    required this.id,
    required this.namaBarang,
    required this.harga,
    required this.image,
  });
}

class PesananRequestEntity {
  final int barangId;
  final String alamat;
  final String kota;
  final String kodePos;
  final String nama;
  final String email;
  final String noTelp;

  PesananRequestEntity({
    required this.barangId,
    required this.alamat,
    required this.kodePos,
    required this.kota,
    required this.nama,
    required this.email,
    required this.noTelp,
  });

  PesananRequest toModel() {
    return PesananRequest(
      barangId: barangId,
      alamat: alamat,
      kodePos: kodePos,
      kota: kota,
      email: email,
      nama: nama,
      noTelp: noTelp,
    );
  }
}
