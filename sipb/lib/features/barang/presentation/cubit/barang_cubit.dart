import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sipb/features/barang/domain/entities/barang_entity.dart';
import 'package:sipb/features/barang/domain/usecase/barang_usecase.dart';

part 'barang_state.dart';

class BarangCubit extends Cubit<BarangState> {
  final BarangUsecase barangUsecase;

  BarangCubit(this.barangUsecase) : super(BarangInitial());

  Future<void> getDataBarang() async {
    emit(BarangLoading());
    try {
      final result = await barangUsecase.getBarang();
      emit(BarangSuccess(result));
    } catch (e) {
      emit(BarangError(e.toString()));
    }
  }
}
