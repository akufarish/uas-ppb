import 'package:sipb/features/auth/data/model/user_model.dart';

class RegisterUserEntity {
  final String name;
  final String email;
  final String? password;
  final String noTelp;

  RegisterUserEntity({
    required this.name,
    required this.email,
    this.password,
    required this.noTelp,
  });

  RegisterUser toModel() {
    return RegisterUser(
      email: email,
      name: name,
      noTelp: noTelp,
      password: password,
    );
  }
}

class LoginRequestEntity {
  final String email;
  final String password;

  LoginRequestEntity({required this.email, required this.password});

  LoginRequest toModel() {
    return LoginRequest(email: email, password: password);
  }
}

class LoginResponseEntity {
  final int id;
  final String name;
  final String email;
  final String role;
  final String token;

  LoginResponseEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.token,
  });
}

class ProfileEntity {
  final int id;
  final String name;
  final String email;
  final String role;
  final String noTelp;

  ProfileEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.noTelp,
  });
}
