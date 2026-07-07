import 'package:dio/dio.dart';
import 'package:flutter/rendering.dart';
import 'package:sipb/core/errors/error_handler.dart';
import 'package:sipb/core/network/api_response.dart';
import 'package:sipb/features/pesanan/data/remote/pesanan_remote.dart';
import 'package:sipb/features/pesanan/domain/entities/pesanan_entity.dart';
import 'package:sipb/features/pesanan/domain/repository/pesanan_repository.dart';

class PesananRepositoryImpl implements PesananRepository {
  final PesananRemote pesananRemote;

  PesananRepositoryImpl(this.pesananRemote);

  @override
  Future<PesananEntity> createPesanan(PesananRequestEntity payload) async {
    try {
      final response = await pesananRemote.createPesanan(payload.toModel());

      if (response.data != null) {
        return response.data!.toModel();
      } else {
        throw Exception(response.message);
      }
    } on DioException catch (e) {
      final errorResult = ApiResponse<dynamic>.fromJson(
        e.response!.data,
        (item) => item,
      );

      debugPrint("gagal: ${errorResult.message}");

      final errorDetail = errorResult.error;

      throw Exception(errorDetail);
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  @override
  Future<List<PesananEntity>> getPesanan() async {
    try {
      final response = await pesananRemote.getPesanan();

      if (response.data != null) {
        return response.data!.map((data) => data.toModel()).toList();
      } else {
        throw Exception(response.message);
      }
    } on DioException catch (e) {
      final errorResult = ApiResponse<dynamic>.fromJson(
        e.response!.data,
        (item) => item,
      );

      debugPrint("gagal: ${errorResult.message}");

      final errorDetail = errorResult.error;

      throw Exception(errorDetail);
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }
}
