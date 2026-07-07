import 'package:dio/dio.dart';
import 'package:flutter/rendering.dart';
import 'package:sipb/core/errors/error_handler.dart';
import 'package:sipb/core/network/api_response.dart';
import 'package:sipb/core/utils/token_manager.dart';
import 'package:sipb/features/auth/data/remote/auth_remote.dart';
import 'package:sipb/features/auth/domain/entities/user_entity.dart';
import 'package:sipb/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemote authRemote;

  AuthRepositoryImpl(this.authRemote);

  @override
  Future<RegisterUserEntity> register(RegisterUserEntity payload) async {
    try {
      final response = await authRemote.register(payload.toModel());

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

  @override
  Future<LoginResponseEntity> login(LoginRequestEntity payload) async {
    try {
      final response = await authRemote.login(payload.toModel());

      if (response.data != null) {
        if (response.data!.role == "admin") {
          throw Exception(
            "Akses ditolak. Akun Admin tidak diperbolehkan masuk ke aplikasi ini.",
          );
        }

        await TokenManager.setToken(response.data!.token);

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

  @override
  Future<ProfileEntity> profile() async {
    try {
      final response = await authRemote.profile();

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

      debugPrint("gagal: ${errorResult.message}");

      final errorDetail = errorResult.error;

      throw Exception(errorDetail);
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  @override
  Future<bool> logout() async {
    try {
      final response = await authRemote.logout();

      if (response.code == 200) {
        await TokenManager.clearToken();
        return true;
      } else {
        return false;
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
