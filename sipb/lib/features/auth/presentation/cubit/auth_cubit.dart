import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sipb/features/auth/domain/entities/user_entity.dart';
import 'package:sipb/features/auth/domain/usecase/auth_usecase.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthUsecase authUsecase;

  AuthCubit(this.authUsecase) : super(AuthInitial());

  Future<bool> login(LoginRequestEntity payload) async {
    emit(AuthLoading());
    try {
      final result = await authUsecase.login(payload);
      emit(AuthSuccess(result));
      return true;
    } catch (e) {
      emit(AuthError(e.toString().replaceAll('Exception: ', '')));
      return false;
    }
  }

  Future<bool> register(RegisterUserEntity payload) async {
    emit(RegisterLoading());
    try {
      final result = await authUsecase.register(payload);
      emit(RegisterSuccess(result));
      return true;
    } catch (e) {
      emit(RegisterError(e.toString().replaceAll('Exception: ', '')));
      return false;
    }
  }

  Future<void> profile() async {
    emit(ProfileLoading());
    try {
      final result = await authUsecase.profile();
      emit(ProfileSuccess(result));
    } catch (e) {
      emit(ProfileError(e.toString().replaceAll("Exception:", "")));
    }
  }

  Future<bool> logout() async {
    emit(AuthLogoutLoading());
    try {
      final result = await authUsecase.logout();

      if (result) {
        emit(AuthLogoutSuccess());
        emit(AuthInitial());
        return true;
      } else {
        emit(AuthLogoutError("Gagal melakukan logout, silakan coba lagi."));
        return false;
      }
    } catch (e) {
      emit(AuthLogoutError(e.toString().replaceAll("Exception: ", "")));
      return false;
    }
  }
}
