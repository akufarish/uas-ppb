import 'package:sipb/features/auth/domain/entities/user_entity.dart';
import 'package:sipb/features/auth/domain/repository/auth_repository.dart';

class AuthUsecase {
  final AuthRepository authRepository;

  AuthUsecase({required this.authRepository});

  Future<RegisterUserEntity> register(RegisterUserEntity payload) async {
    return await authRepository.register(payload);
  }

  Future<LoginResponseEntity> login(LoginRequestEntity payload) async {
    return await authRepository.login(payload);
  }

  Future<ProfileEntity> profile() async {
    return await authRepository.profile();
  }

  Future<bool> logout() async {
    return await authRepository.logout();
  }
}
