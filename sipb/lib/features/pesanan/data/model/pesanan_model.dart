import 'package:json_annotation/json_annotation.dart';
import 'package:sipb/features/pesanan/domain/entities/pesanan_entity.dart';

part 'pesanan_model.g.dart';

@JsonSerializable()
class Pesanan {
  final int id;
  final String alamat;
  final String kota;
  @JsonKey(name: "kode_pos")
  final String kodePos;
  final PesananUser user;
  final PesananBarang barang;
  final String nama;
  final String email;
  @JsonKey(name: "no_telp")
  final String noTelp;
  @JsonKey(name: "status_pesanan")
  final String? statusPesanan;

  Pesanan({
    required this.id,
    required this.alamat,
    required this.kodePos,
    required this.kota,
    required this.user,
    required this.barang,
    required this.nama,
    required this.email,
    required this.noTelp,
    this.statusPesanan,
  });

  factory Pesanan.fromJson(Map<String, dynamic> json) =>
      _$PesananFromJson(json);

  Map<String, dynamic> toJson() => _$PesananToJson(this);

  PesananEntity toModel() {
    return PesananEntity(
      id: id,
      alamat: alamat,
      kodePos: kodePos,
      kota: kota,
      user: user.toModel(),
      barang: barang.toModel(),
      statusPesanan: statusPesanan ?? "null",
      email: email,
      nama: nama,
      noTelp: noTelp,
    );
  }
}

@JsonSerializable()
class PesananUser {
  final int id;
  final String name;
  final String email;

  PesananUser({required this.id, required this.name, required this.email});

  factory PesananUser.fromJson(Map<String, dynamic> json) =>
      _$PesananUserFromJson(json);

  Map<String, dynamic> toJson() => _$PesananUserToJson(this);

  PesananUserEntity toModel() {
    return PesananUserEntity(id: id, name: name, email: email);
  }
}

@JsonSerializable()
class PesananBarang {
  final int id;
  @JsonKey(name: "nama_barang")
  final String namaBarang;
  final int harga;
  final String image;

  PesananBarang({
    required this.id,
    required this.namaBarang,
    required this.harga,
    required this.image,
  });

  factory PesananBarang.fromJson(Map<String, dynamic> json) =>
      _$PesananBarangFromJson(json);

  Map<String, dynamic> toJson() => _$PesananBarangToJson(this);

  PesananBarangEntity toModel() {
    return PesananBarangEntity(
      id: id,
      namaBarang: namaBarang,
      harga: harga,
      image: image,
    );
  }
}

@JsonSerializable()
class PesananRequest {
  @JsonKey(name: "barang_id")
  final int barangId;
  final String alamat;
  final String kota;
  @JsonKey(name: "kode_pos")
  final String kodePos;
  final String nama;
  final String email;
  @JsonKey(name: "no_telp")
  final String noTelp;

  PesananRequest({
    required this.barangId,
    required this.alamat,
    required this.kodePos,
    required this.kota,
    required this.nama,
    required this.email,
    required this.noTelp,
  });

  factory PesananRequest.fromJson(Map<String, dynamic> json) =>
      _$PesananRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PesananRequestToJson(this);
}
