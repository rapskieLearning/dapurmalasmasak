import 'package:flutter/material.dart';
import '../helpers/catering_data.dart';
import '../widget/success_dialog.dart';
import '../widget/warning_dialog.dart';
import 'data_form.dart';

class DataDetail extends StatefulWidget {
  final int index;

  const DataDetail({
    super.key,
    required this.index,
  });

  @override
  State<DataDetail> createState() => _DataDetailState();
}

class _DataDetailState extends State<DataDetail> {
  String formatRupiah(int angka) {
    return 'Rp ${angka.toString()}';
  }

  Future<void> bukaEditData() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DataForm(index: widget.index),
      ),
    );

    if (result == true) {
      setState(() {});
    }
  }

  Future<void> hapusData() async {
    final confirm = await showWarningDialog(
      context,
      title: 'Hapus Data',
      message: 'Apakah kamu yakin ingin menghapus menu catering ini?',
    );

    if (!confirm) return;

    CateringData.hapusData(widget.index);

    await showSuccessDialog(
      context,
      title: 'Data Dihapus',
      message: 'Menu catering berhasil dihapus.',
    );

    if (!mounted) return;

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final data = CateringData.menuList[widget.index];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Menu'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        color: Colors.orange.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.dinner_dining,
                        size: 60,
                        color: Colors.orange,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      data.nama,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      data.paket,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const Divider(height: 32),
                    detailItem(
                      icon: Icons.qr_code,
                      title: 'Kode Menu',
                      value: data.kode,
                    ),
                    detailItem(
                      icon: Icons.payments,
                      title: 'Harga',
                      value: formatRupiah(data.harga),
                    ),
                    detailItem(
                      icon: Icons.people,
                      title: 'Jumlah Porsi',
                      value: '${data.jumlahPorsi} porsi',
                    ),
                    detailItem(
                      icon: Icons.description,
                      title: 'Keterangan',
                      value: data.keterangan,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: bukaEditData,
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: hapusData,
                      icon: const Icon(Icons.delete),
                      label: const Text('Hapus'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget detailItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.orange.shade100,
            child: Icon(
              icon,
              color: Colors.orange,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}