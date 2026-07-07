part of 'auth_cubit.dart';

@immutable
abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final LoginResponseEntity loginResponseEntity;

  AuthSuccess(this.loginResponseEntity);
}

class AuthError extends AuthState {
  final String errorMessage;
  AuthError(this.errorMessage);
}

class RegisterLoading extends AuthState {}

class RegisterSuccess extends AuthState {
  final RegisterUserEntity registerResponseEntity;

  RegisterSuccess(this.registerResponseEntity);
}

class RegisterError extends AuthState {
  final String errorMessage;
  RegisterError(this.errorMessage);
}

class ProfileInitial extends AuthState {}

class ProfileLoading extends AuthState {}

class ProfileSuccess extends AuthState {
  final ProfileEntity userResponseEntity;

  ProfileSuccess(this.userResponseEntity);
}

class ProfileError extends AuthState {
  final String errorMessage;
  ProfileError(this.errorMessage);
}

class AuthLogoutLoading extends AuthState {}

class AuthLogoutSuccess extends AuthState {}

class AuthLogoutError extends AuthState {
  final String errorMessage;
  AuthLogoutError(this.errorMessage);
}
