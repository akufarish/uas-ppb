import 'package:dio/dio.dart';
import 'package:flutter/rendering.dart';
import 'package:sipb/core/errors/error_handler.dart';
import 'package:sipb/core/network/api_response.dart';
import 'package:sipb/features/barang/data/remote/barang_remote.dart';
import 'package:sipb/features/barang/domain/entities/barang_entity.dart';
import 'package:sipb/features/barang/domain/repository/barang_repository.dart';

class BarangRepositoryImpl implements BarangRepository {
  final BarangRemote barangRemote;

  BarangRepositoryImpl(this.barangRemote);

  @override
  Future<List<BarangEntity>> getBarang() async {
    try {
      final response = await barangRemote.getBarang();

      if (response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } on DioException catch (e) {
      final errorResult = ApiResponse<dynamic>.fromJson(
        e.response!.data,
        (item) => item,
      );

      debugPrint("gagal login: ${errorResult.message}");

      final errorDetail = errorResult.error;

      throw Exception(errorDetail);
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }
}
