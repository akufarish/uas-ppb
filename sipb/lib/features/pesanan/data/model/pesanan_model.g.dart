// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pesanan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pesanan _$PesananFromJson(Map<String, dynamic> json) => Pesanan(
  id: (json['id'] as num).toInt(),
  alamat: json['alamat'] as String,
  kodePos: json['kode_pos'] as String,
  kota: json['kota'] as String,
  user: PesananUser.fromJson(json['user'] as Map<String, dynamic>),
  barang: PesananBarang.fromJson(json['barang'] as Map<String, dynamic>),
  nama: json['nama'] as String,
  email: json['email'] as String,
  noTelp: json['no_telp'] as String,
  statusPesanan: json['status_pesanan'] as String?,
);

Map<String, dynamic> _$PesananToJson(Pesanan instance) => <String, dynamic>{
  'id': instance.id,
  'alamat': instance.alamat,
  'kota': instance.kota,
  'kode_pos': instance.kodePos,
  'user': instance.user,
  'barang': instance.barang,
  'nama': instance.nama,
  'email': instance.email,
  'no_telp': instance.noTelp,
  'status_pesanan': instance.statusPesanan,
};

PesananUser _$PesananUserFromJson(Map<String, dynamic> json) => PesananUser(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  email: json['email'] as String,
);

Map<String, dynamic> _$PesananUserToJson(PesananUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
    };

PesananBarang _$PesananBarangFromJson(Map<String, dynamic> json) =>
    PesananBarang(
      id: (json['id'] as num).toInt(),
      namaBarang: json['nama_barang'] as String,
      harga: (json['harga'] as num).toInt(),
      image: json['image'] as String,
    );

Map<String, dynamic> _$PesananBarangToJson(PesananBarang instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama_barang': instance.namaBarang,
      'harga': instance.harga,
      'image': instance.image,
    };

PesananRequest _$PesananRequestFromJson(Map<String, dynamic> json) =>
    PesananRequest(
      barangId: (json['barang_id'] as num).toInt(),
      alamat: json['alamat'] as String,
      kodePos: json['kode_pos'] as String,
      kota: json['kota'] as String,
      nama: json['nama'] as String,
      email: json['email'] as String,
      noTelp: json['no_telp'] as String,
    );

Map<String, dynamic> _$PesananRequestToJson(PesananRequest instance) =>
    <String, dynamic>{
      'barang_id': instance.barangId,
      'alamat': instance.alamat,
      'kota': instance.kota,
      'kode_pos': instance.kodePos,
      'nama': instance.nama,
      'email': instance.email,
      'no_telp': instance.noTelp,
    };
