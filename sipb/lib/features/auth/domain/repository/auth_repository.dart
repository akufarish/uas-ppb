import 'package:sipb/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<RegisterUserEntity> register(RegisterUserEntity payload);

  Future<LoginResponseEntity> login(LoginRequestEntity payload);

  Future<ProfileEntity> profile();

  Future<bool> logout();
}
