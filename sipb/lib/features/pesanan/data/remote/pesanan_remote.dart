import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:sipb/core/network/api_response.dart';
import 'package:sipb/features/pesanan/data/model/pesanan_model.dart';

part 'pesanan_remote.g.dart';

@RestApi()
abstract class PesananRemote {
  factory PesananRemote(Dio dio, {String baseUrl}) = _PesananRemote;

  @POST("/api/v1/pesanan")
  Future<ApiResponse<Pesanan>> createPesanan(@Body() PesananRequest payload);

  @GET("/api/v1/pesanan")
  Future<ApiResponse<List<Pesanan>>> getPesanan();
}
