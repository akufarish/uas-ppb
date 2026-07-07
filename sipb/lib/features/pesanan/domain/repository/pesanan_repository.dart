import 'package:sipb/features/pesanan/domain/entities/pesanan_entity.dart';

abstract class PesananRepository {
  Future<PesananEntity> createPesanan(PesananRequestEntity payload);

  Future<List<PesananEntity>> getPesanan();
}
