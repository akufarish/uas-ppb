import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sipb/features/pesanan/domain/entities/pesanan_entity.dart';
import 'package:sipb/features/pesanan/domain/usecase/pesanan_usecase.dart';

part 'pesanan_state.dart';

class PesananCubit extends Cubit<PesananState> {
  final PesananUsecase pesananUsecase;

  PesananCubit(this.pesananUsecase) : super(PesananInitial());

  Future<bool> createPesanan(PesananRequestEntity payload) async {
    emit(PesananLoading());
    try {
      final result = await pesananUsecase.createPesanan(payload);
      emit(PesananSuccess(result));
      return true;
    } catch (e) {
      emit(PesananError(e.toString().replaceAll('Exception: ', '')));
      return false;
    }
  }

  Future<void> fetchPesanan() async {
    emit(PesananGetLoading());
    try {
      final result = await pesananUsecase.getPesanan();
      emit(PesananGetSuccess(result));
    } catch (e) {
      emit(PesananGetError(e.toString().replaceAll('Exception: ', '')));
    }
  }
}
