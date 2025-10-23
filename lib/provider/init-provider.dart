import 'package:flutter/foundation.dart';
import 'package:neraca_limbah_pelindo/models/init_data_model.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';

class InitProvider extends ChangeNotifier {
  List lokasi = [];
  List jenis = [];
  List jadwal = [];
  List tps = [];
  List kategori = [];
  List satuan = [];

  String waktu = '';

  get time {
    return waktu;
  }

  void addWaktu(String time) {
    // print('executed');
    waktu = time;
    notifyListeners();
  }

  void clearWaktu() {
    waktu = '';
    notifyListeners();
  }

  List<Lokasi> get lokasiItem {
    return [...lokasi];
  }

  List<Jenis> get jenisItem {
    return [...jenis];
  }

  List<Jadwal> get jadwalItem {
    return [...jadwal];
  }

  List<TPS> get tpsItem {
    return [...tps];
  }

  void getTheData() {
    jenis = [];
    kategori = [];
    Services().getApi('init-data', null).then((val) {
      print(val);
      for (var value in val['data']['jenis']) {
        jenis.add(value);
      }
      for (var value in val['data']['kategori']) {
        kategori.add(value);
      }
      for (var value in val['data']['satuan']) {
        satuan.add(value);
      }
      print(satuan);
    });
  }
}
