import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:sipb/core/network/api_response.dart';
import 'package:sipb/features/barang/data/model/barang_model.dart';

part 'barang_remote.g.dart';

@RestApi()
abstract class BarangRemote {
  factory BarangRemote(Dio dio, {String baseUrl}) = _BarangRemote;

  @GET("/api/v1/barang")
  Future<ApiResponse<List<BarangModel>>> getBarang();
}
