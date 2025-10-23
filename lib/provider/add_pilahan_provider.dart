import 'package:flutter/foundation.dart';

class PilahanModel {
  String idKategori;
  String idJenis;
  String namaKategori;
  String namaJenis;
  double jumlah;
  String satuan;
  String satuanId;

  PilahanModel({
    this.idKategori,
    this.idJenis,
    this.namaKategori,
    this.namaJenis,
    this.jumlah,
    this.satuan,
    this.satuanId,
  });
}

class AddPilahanProvider extends ChangeNotifier {
  Map<String, PilahanModel> items = {};
  Map<String, dynamic> body = {};

  String namaKategori;
  String idKategori;
  String noTransaksi;
  String idTransaksi;
  String jenis;
  String satuanId;

  int berat = 0;
  int volume = 0;

  Map<String, PilahanModel> get pilahanItem {
    return {...items};
  }

  void setJenis(String val, String valId) {
    jenis = val;
    satuanId = valId;
    notifyListeners();
  }

  void addItem(
      {String kategori,
      String kategoriId,
      String jenisId,
      String jenis,
      double jumlah,
      String satuan,
      String satuanId}) {
        print(jenisId);
        print(idKategori);
        print(satuanId);
        print('id: '+jenisId + idKategori + satuanId);
    if (items.containsKey(jenisId + idKategori + satuanId)) {
      items.update(
          jenisId + idKategori + satuanId,
          (currentSelected) => PilahanModel(
              idJenis: currentSelected.idJenis,
              idKategori: currentSelected.idKategori,
              namaJenis: currentSelected.namaJenis,
              namaKategori: currentSelected.namaKategori,
              satuan: currentSelected.satuan,
              satuanId: currentSelected.satuanId,
              jumlah: currentSelected.jumlah += jumlah));
    } else {
      items.putIfAbsent(
          jenisId + idKategori + satuanId,
          () => PilahanModel(
                idJenis: jenisId,
                idKategori: kategoriId,
                namaJenis: jenis,
                namaKategori: kategori,
                jumlah: jumlah,
                satuanId: satuanId,
                satuan: satuan,
              ));
    }
    satuanId = null;
    jenis = null;
    notifyListeners();
  }

  void clear() {
    items = {};
    body = {};
    berat = 0;
    volume = 0;
    jenis = null;
    satuanId = null;
    namaKategori = null;
    idTransaksi = null;
    noTransaksi = null;
    idTransaksi = null;

    notifyListeners();
  }

  int getTotalBerat() {
    berat = 0;
    for (var i = 0; i < items.values.toList().length; i++) {
      // berat += items.values.toList()[i].berat;
    }
    return berat;
  }

  int getTotalVolume() {
    volume = 0;
    for (var i = 0; i < items.values.toList().length; i++) {
      // volume += items.values.toList()[i].volume;
    }
    return volume;
  }
}
