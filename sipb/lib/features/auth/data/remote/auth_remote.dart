import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:sipb/core/network/api_response.dart';
import 'package:sipb/features/auth/data/model/user_model.dart';
part 'auth_remote.g.dart';

@RestApi()
abstract class AuthRemote {
  factory AuthRemote(Dio dio, {String baseUrl}) = _AuthRemote;

  @POST("/api/v1/auth/register")
  Future<ApiResponse<RegisterUser>> register(@Body() RegisterUser payload);

  @POST("/api/v1/auth/login")
  Future<ApiResponse<LoginResponse>> login(@Body() LoginRequest payload);

  @GET("/api/v1/me")
  Future<ApiResponse<ProfileResponse>> profile();

  @POST("/api/v1/logout")
  Future<ApiResponse<void>> logout();
}
