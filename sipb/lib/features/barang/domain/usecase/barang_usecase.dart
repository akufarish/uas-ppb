import 'package:sipb/features/barang/domain/entities/barang_entity.dart';
import 'package:sipb/features/barang/domain/repository/barang_repository.dart';

class BarangUsecase {
  final BarangRepository barangRepository;

  BarangUsecase({required this.barangRepository});

  Future<List<BarangEntity>> getBarang() async {
    return await barangRepository.getBarang();
  }
}
