import 'package:json_annotation/json_annotation.dart';
import 'package:sipb/features/barang/domain/entities/barang_entity.dart';

part 'barang_model.g.dart';

@JsonSerializable()
class BarangModel extends BarangEntity {
  BarangModel({
    required super.id,
    @JsonKey(name: "nama_barang") required super.namaBarang,
    @JsonKey(name: "harga_barang") required super.hargaBarang,
    @JsonKey(name: "stok_barang") required super.stokBarang,
    @JsonKey(name: "deskripsi_barang") required super.deskripsiBarang,
    required super.image,
  });

  factory BarangModel.fromJson(Map<String, dynamic> json) =>
      _$BarangModelFromJson(json);

  Map<String, dynamic> toJson() => _$BarangModelToJson(this);
}
