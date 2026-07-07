part of 'barang_cubit.dart';

@immutable
abstract class BarangState {}

class BarangInitial extends BarangState {}

class BarangLoading extends BarangState {}

class BarangSuccess extends BarangState {
  final List<BarangEntity> barang;

  BarangSuccess(this.barang);
}

class BarangError extends BarangState {
  final String errorMessage;
  BarangError(this.errorMessage);
}
