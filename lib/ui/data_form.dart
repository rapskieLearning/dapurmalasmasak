import 'package:flutter/material.dart';
import '../helpers/catering_data.dart';
import '../model/catering_model.dart';
import '../widget/success_dialog.dart';

class DataForm extends StatefulWidget {
  final int? index;

  const DataForm({
    super.key,
    this.index,
  });

  @override
  State<DataForm> createState() => _DataFormState();
}

class _DataFormState extends State<DataForm> {
  final formKey = GlobalKey<FormState>();

  final kodeController = TextEditingController();
  final namaController = TextEditingController();
  final paketController = TextEditingController();
  final hargaController = TextEditingController();
  final jumlahPorsiController = TextEditingController();
  final keteranganController = TextEditingController();

  bool get isEdit => widget.index != null;

  @override
  void initState() {
    super.initState();

    if (isEdit) {
      final data = CateringData.menuList[widget.index!];

      kodeController.text = data.kode;
      namaController.text = data.nama;
      paketController.text = data.paket;
      hargaController.text = data.harga.toString();
      jumlahPorsiController.text = data.jumlahPorsi.toString();
      keteranganController.text = data.keterangan;
    }
  }

  @override
  void dispose() {
    kodeController.dispose();
    namaController.dispose();
    paketController.dispose();
    hargaController.dispose();
    jumlahPorsiController.dispose();
    keteranganController.dispose();
    super.dispose();
  }

  Future<void> simpanData() async {
    if (!formKey.currentState!.validate()) return;

    final dataBaru = CateringModel(
      kode: kodeController.text.trim(),
      nama: namaController.text.trim(),
      paket: paketController.text.trim(),
      harga: int.parse(hargaController.text.trim()),
      jumlahPorsi: int.parse(jumlahPorsiController.text.trim()),
      keterangan: keteranganController.text.trim(),
    );

    if (isEdit) {
      CateringData.ubahData(widget.index!, dataBaru);

      await showSuccessDialog(
        context,
        title: 'Data Diubah',
        message: 'Menu catering berhasil diperbarui.',
      );
    } else {
      CateringData.tambahData(dataBaru);

      await showSuccessDialog(
        context,
        title: 'Data Ditambahkan',
        message: 'Menu catering berhasil ditambahkan.',
      );
    }

    if (!mounted) return;

    Navigator.pop(context, true);
  }

  String? validasiKosong(String? value, String field) {
    if (value == null || value.trim().isEmpty) {
      return '$field tidak boleh kosong';
    }

    return null;
  }

  String? validasiAngka(String? value, String field) {
    if (value == null || value.trim().isEmpty) {
      return '$field tidak boleh kosong';
    }

    final angka = int.tryParse(value);

    if (angka == null) {
      return '$field harus berupa angka';
    }

    if (angka <= 0) {
      return '$field harus lebih dari 0';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final title = isEdit ? 'Edit Menu Catering' : 'Tambah Menu Catering';

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: kodeController,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(
                  labelText: 'Kode Menu',
                  prefixIcon: Icon(Icons.qr_code),
                ),
                validator: (value) {
                  final kosong = validasiKosong(value, 'Kode menu');

                  if (kosong != null) {
                    return kosong;
                  }

                  final kodeAda = CateringData.kodeSudahAda(
                    value!.trim(),
                    abaikanIndex: widget.index,
                  );

                  if (kodeAda) {
                    return 'Kode menu sudah digunakan';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Menu',
                  prefixIcon: Icon(Icons.fastfood),
                ),
                validator: (value) {
                  return validasiKosong(value, 'Nama menu');
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: paketController,
                decoration: const InputDecoration(
                  labelText: 'Jenis Paket',
                  prefixIcon: Icon(Icons.category),
                  hintText: 'Contoh: Paket Hemat',
                ),
                validator: (value) {
                  return validasiKosong(value, 'Jenis paket');
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: hargaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Harga',
                  prefixIcon: Icon(Icons.payments),
                ),
                validator: (value) {
                  return validasiAngka(value, 'Harga');
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: jumlahPorsiController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Jumlah Porsi',
                  prefixIcon: Icon(Icons.people),
                ),
                validator: (value) {
                  return validasiAngka(value, 'Jumlah porsi');
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: keteranganController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Keterangan',
                  prefixIcon: Icon(Icons.description),
                ),
                validator: (value) {
                  return validasiKosong(value, 'Keterangan');
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: simpanData,
                  icon: Icon(isEdit ? Icons.save : Icons.add),
                  label: Text(isEdit ? 'Ubah Data' : 'Simpan Data'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}