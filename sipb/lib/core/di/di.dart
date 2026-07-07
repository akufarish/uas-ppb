import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:sipb/core/utils/token_manager.dart';
import 'package:sipb/features/auth/data/remote/auth_remote.dart';
import 'package:sipb/features/auth/data/repository/auth_repository_impl.dart';
import 'package:sipb/features/auth/domain/repository/auth_repository.dart';
import 'package:sipb/features/auth/domain/usecase/auth_usecase.dart';
import 'package:sipb/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sipb/features/barang/data/remote/barang_remote.dart';
import 'package:sipb/features/barang/data/repository/barang_repository_impl.dart';
import 'package:sipb/features/barang/domain/repository/barang_repository.dart';
import 'package:sipb/features/barang/domain/usecase/barang_usecase.dart';
import 'package:sipb/features/barang/presentation/cubit/barang_cubit.dart';
import 'package:sipb/features/pesanan/data/remote/pesanan_remote.dart';
import 'package:sipb/features/pesanan/data/repository/pesanan_repository_impl.dart';
import 'package:sipb/features/pesanan/domain/repository/pesanan_repository.dart';
import 'package:sipb/features/pesanan/domain/usecase/pesanan_usecase.dart';
import 'package:sipb/features/pesanan/presentation/cubit/pesanan_cubit.dart';

final getIt = GetIt.instance;

void setup() {
  final String baseUrl = dotenv.get("BASE_URL");

  final dio = Dio(
    BaseOptions(
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        String? token = await TokenManager.getAccessToken();

        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }

        return handler.next(options);
      },
      onResponse: (response, handler) {
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        if (e.response?.statusCode == 401) {}
        return handler.next(e);
      },
    ),
  );

  getIt.registerSingleton<Dio>(dio);

  getIt.registerFactory(() => AuthRemote(getIt(), baseUrl: baseUrl));
  getIt.registerFactory<AuthRepository>(() => AuthRepositoryImpl(getIt()));
  getIt.registerFactory<AuthUsecase>(
    () => AuthUsecase(authRepository: getIt()),
  );
  getIt.registerFactory(() => AuthCubit(getIt()));

  getIt.registerFactory(() => BarangRemote(getIt(), baseUrl: baseUrl));
  getIt.registerFactory<BarangRepository>(() => BarangRepositoryImpl(getIt()));
  getIt.registerFactory<BarangUsecase>(
    () => BarangUsecase(barangRepository: getIt()),
  );
  getIt.registerFactory(() => BarangCubit(getIt()));

  getIt.registerFactory(() => PesananRemote(getIt(), baseUrl: baseUrl));
  getIt.registerFactory<PesananRepository>(
    () => PesananRepositoryImpl(getIt()),
  );
  getIt.registerFactory<PesananUsecase>(
    () => PesananUsecase(pesananRepository: getIt()),
  );
  getIt.registerFactory(() => PesananCubit(getIt()));
}
