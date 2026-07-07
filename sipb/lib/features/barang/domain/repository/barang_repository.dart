import 'package:sipb/features/barang/domain/entities/barang_entity.dart';

abstract class BarangRepository {
  Future<List<BarangEntity>> getBarang();
}
