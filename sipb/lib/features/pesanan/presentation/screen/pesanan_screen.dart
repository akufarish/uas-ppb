import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sipb/features/pesanan/presentation/cubit/pesanan_cubit.dart';
import 'package:sipb/features/pesanan/presentation/screen/detail_pesanan.dart';

class PesananScreen extends StatefulWidget {
  const PesananScreen({super.key});

  @override
  State<PesananScreen> createState() => _PesananScreenState();
}

class _PesananScreenState extends State<PesananScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PesananCubit>().fetchPesanan();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daftar Pesanan Saya',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue[800],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<PesananCubit>().fetchPesanan();
        },
        child: BlocBuilder<PesananCubit, PesananState>(
          builder: (context, state) {
            if (state is PesananGetLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is PesananGetError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 60,
                        color: Colors.red,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        state.errorMessage,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () =>
                            context.read<PesananCubit>().fetchPesanan(),
                        child: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (state is PesananGetSuccess) {
              final listPesanan = state.listPesanan;

              if (listPesanan.isEmpty) {
                return const Center(
                  child: Text(
                    'Belum ada riwayat pesanan.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: listPesanan.length,
                itemBuilder: (context, index) {
                  final pesanan = listPesanan[index];
                  final statusRaw = pesanan.statusPesanan ?? 'pending';
                  final status = statusRaw.toLowerCase();

                  Color backgroundColor;
                  Color textColor;

                  switch (status) {
                    case 'success':
                      backgroundColor = Colors.green[100]!;
                      textColor = Colors.green[800]!;
                      break;
                    case 'rejected':
                      backgroundColor = Colors.red[100]!;
                      textColor = Colors.red[800]!;
                      break;
                    case 'pending':
                    default:
                      backgroundColor = Colors.orange[100]!;
                      textColor = Colors.orange[800]!;
                      break;
                  }

                  final displayStatus = status.isEmpty
                      ? "-"
                      : "${status[0].toUpperCase()}${status.substring(1)}";

                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPesanan(pesanan: pesanan),
                        ),
                      );
                    },
                    child: Card(
                      margin: const EdgeInsets.only(bottom: 12.0),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Pesanan #${pesanan.id}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: backgroundColor,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    displayStatus,
                                    style: TextStyle(
                                      color: textColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: 20),
                            Row(
                              children: [
                                Icon(
                                  Icons.shopping_bag,
                                  color: Colors.blue[800],
                                  size: 30,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        pesanan.barang.namaBarang,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Rp ${pesanan.barang.harga}',
                                        style: TextStyle(
                                          color: Colors.orange[900],
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: 20),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  size: 16,
                                  color: Colors.grey,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    '${pesanan.alamat}, Kp. ${pesanan.kodePos}, ${pesanan.kota}',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }

            return const Center(child: Text('Memuat riwayat pesanan...'));
          },
        ),
      ),
    );
  }
}
