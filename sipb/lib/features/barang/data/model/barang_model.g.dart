// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'barang_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BarangModel _$BarangModelFromJson(Map<String, dynamic> json) => BarangModel(
  id: (json['id'] as num).toInt(),
  namaBarang: json['nama_barang'] as String,
  hargaBarang: (json['harga_barang'] as num).toInt(),
  stokBarang: (json['stok_barang'] as num).toInt(),
  deskripsiBarang: json['deskripsi_barang'] as String,
  image: json['image'] as String,
);

Map<String, dynamic> _$BarangModelToJson(BarangModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama_barang': instance.namaBarang,
      'harga_barang': instance.hargaBarang,
      'stok_barang': instance.stokBarang,
      'image': instance.image,
      'deskripsi_barang': instance.deskripsiBarang,
    };
