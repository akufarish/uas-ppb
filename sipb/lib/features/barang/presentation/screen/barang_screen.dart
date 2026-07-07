import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sipb/features/barang/domain/entities/barang_entity.dart';
import 'package:sipb/features/barang/presentation/cubit/barang_cubit.dart';
import 'package:sipb/features/barang/presentation/screen/detail_barang.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BarangScreen extends StatefulWidget {
  const BarangScreen({super.key});

  @override
  State<BarangScreen> createState() => _BarangScreenState();
}

class _BarangScreenState extends State<BarangScreen> {
  final String baseUrl = dotenv.get("BASE_URL");

  @override
  void initState() {
    super.initState();
    context.read<BarangCubit>().getDataBarang();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BarangCubit, BarangState>(
      listener: (context, state) {
        if (state is BarangError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Daftar Barang',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          elevation: 0,
          backgroundColor: Colors.blue[800],
          foregroundColor: Colors.white,
        ),
        body: BlocBuilder<BarangCubit, BarangState>(
          builder: (context, state) {
            if (state is BarangLoading) {
              final List<BarangEntity> dummyList = List.generate(
                2,
                (index) => BarangEntity(
                  id: index,
                  namaBarang: "Nama Barang Mockup Panjang",
                  hargaBarang: 999999,
                  stokBarang: 99,
                  image: "",
                  deskripsiBarang: "",
                ),
              );
              return Skeletonizer(
                enabled: true,
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: dummyList.length,
                  itemBuilder: (context, index) {
                    return _buildCardBarang(dummyList[index]);
                  },
                ),
              );
            }

            if (state is BarangSuccess) {
              final List<BarangEntity> listBarang = state.barang;

              if (listBarang.isEmpty) {
                return const Center(child: Text('Tidak ada data barang'));
              }

              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, 
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12, 
                  childAspectRatio:
                      0.75, 
                ),
                itemCount: listBarang.length,
                itemBuilder: (context, index) {
                  final barang = listBarang[index];
                  return _buildCardBarang(barang);
                },
              );
            }

            return const Center(child: Text('Gagal memuat data barang.'));
          },
        ),
      ),
    );
  }

  Widget _buildCardBarang(BarangEntity barang) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailBarang(barang: barang)),
        );
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip
            .antiAlias, 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: Image.network(
                  "${baseUrl}/${barang.image}",
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.broken_image,
                      size: 50,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    barang.namaBarang,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),

                  Text(
                    'Rp ${barang.hargaBarang.toString()}',
                    style: TextStyle(
                      color: Colors.blue[800],
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(
                        Icons.inventory_2_outlined,
                        size: 14,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Stok: ${barang.stokBarang}',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
