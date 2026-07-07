part of 'pesanan_cubit.dart';

@immutable
abstract class PesananState {}

class PesananInitial extends PesananState {}

class PesananLoading extends PesananState {}

class PesananSuccess extends PesananState {
  final PesananEntity pesanan;

  PesananSuccess(this.pesanan);
}

class PesananError extends PesananState {
  final String errorMessage;
  PesananError(this.errorMessage);
}

class PesananGetLoading extends PesananState {}

class PesananGetSuccess extends PesananState {
  final List<PesananEntity> listPesanan;
  PesananGetSuccess(this.listPesanan);
}

class PesananGetError extends PesananState {
  final String errorMessage;
  PesananGetError(this.errorMessage);
}
