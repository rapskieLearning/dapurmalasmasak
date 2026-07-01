import '../model/catering_model.dart';

class CateringData {
  static List<CateringModel> menuList = [
    CateringModel(
      kode: 'CT001',
      nama: 'Paket Nasi Ayam Geprek',
      paket: 'Paket Hemat',
      harga: 18000,
      jumlahPorsi: 25,
      keterangan: 'Nasi, ayam geprek, lalapan, sambal, dan air mineral.',
    ),
    CateringModel(
      kode: 'CT002',
      nama: 'Paket Nasi Rendang',
      paket: 'Paket Premium',
      harga: 28000,
      jumlahPorsi: 20,
      keterangan: 'Nasi, rendang sapi, sayur, sambal, kerupuk, dan buah.',
    ),
    CateringModel(
      kode: 'CT003',
      nama: 'Paket Snack Box',
      paket: 'Paket Acara',
      harga: 15000,
      jumlahPorsi: 40,
      keterangan: 'Risol, bolu, lemper, air mineral, dan tisu.',
    ),
  ];

  static void tambahData(CateringModel data) {
    menuList.add(data);
  }

  static void ubahData(int index, CateringModel data) {
    menuList[index] = data;
  }

  static void hapusData(int index) {
    menuList.removeAt(index);
  }

  static bool kodeSudahAda(String kode, {int? abaikanIndex}) {
    for (int i = 0; i < menuList.length; i++) {
      if (i == abaikanIndex) continue;

      if (menuList[i].kode.toLowerCase() == kode.toLowerCase()) {
        return true;
      }
    }

    return false;
  }
}