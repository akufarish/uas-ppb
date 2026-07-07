import 'package:sipb/features/pesanan/domain/entities/pesanan_entity.dart';
import 'package:sipb/features/pesanan/domain/repository/pesanan_repository.dart';

class PesananUsecase {
  final PesananRepository pesananRepository;

  PesananUsecase({required this.pesananRepository});

  Future<PesananEntity> createPesanan(PesananRequestEntity payload) async {
    return await pesananRepository.createPesanan(payload);
  }

  Future<List<PesananEntity>> getPesanan() async {
    return await pesananRepository.getPesanan();
  }
}
