import 'package:flutter/material.dart';
import '../helpers/catering_data.dart';
import 'data_detail.dart';
import 'data_form.dart';

class DataPage extends StatefulWidget {
  const DataPage({super.key});

  @override
  State<DataPage> createState() => _DataPageState();
}

class _DataPageState extends State<DataPage> {
  final searchController = TextEditingController();

  String keyword = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  String formatRupiah(int angka) {
    return 'Rp ${angka.toString()}';
  }

  List<int> getFilteredIndex() {
    final result = <int>[];

    for (int i = 0; i < CateringData.menuList.length; i++) {
      final data = CateringData.menuList[i];

      final cocokKode = data.kode.toLowerCase().contains(
            keyword.toLowerCase(),
          );

      final cocokNama = data.nama.toLowerCase().contains(
            keyword.toLowerCase(),
          );

      if (cocokKode || cocokNama) {
        result.add(i);
      }
    }

    return result;
  }

  Future<void> bukaTambahData() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DataForm(),
      ),
    );

    if (result == true) {
      setState(() {});
    }
  }

  Future<void> bukaDetailData(int index) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DataDetail(index: index),
      ),
    );

    if (result == true) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredIndex = getFilteredIndex();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Menu Catering'),
        actions: [
          IconButton(
            onPressed: bukaTambahData,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: bukaTambahData,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              decoration: const InputDecoration(
                labelText: 'Cari kode atau nama menu',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  keyword = value;
                });
              },
            ),
          ),
          Expanded(
            child: filteredIndex.isEmpty
                ? const Center(
                    child: Text('Data tidak ditemukan'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 90),
                    itemCount: filteredIndex.length,
                    itemBuilder: (context, index) {
                      final realIndex = filteredIndex[index];
                      final data = CateringData.menuList[realIndex];

                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(14),
                          leading: CircleAvatar(
                            backgroundColor: Colors.orange.shade100,
                            child: const Icon(
                              Icons.lunch_dining,
                              color: Colors.orange,
                            ),
                          ),
                          title: Text(
                            data.nama,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            'Kode: ${data.kode}\n${data.paket} • ${data.jumlahPorsi} porsi',
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.arrow_forward_ios, size: 16),
                              const SizedBox(height: 5),
                              Text(
                                formatRupiah(data.harga),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          onTap: () {
                            bukaDetailData(realIndex);
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}