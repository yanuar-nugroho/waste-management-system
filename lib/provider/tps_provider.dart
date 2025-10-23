import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:neraca_limbah_pelindo/models/tps_model.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TPSProvider extends ChangeNotifier {
  List<TPS> items = [];
  List transaksiTps = [];
  List transaksiJenis = [];
  List<Map<String, dynamic>> kurangiTpsItem = [];

  

  SharedPreferences pref;
  double volume;
  double berat;

  List<TPS> get listTps {
    return [...items];
  }

  void fetchTPS() async {
    // Services().getTPS().then((val) {
    //   print(val);
    //   items = val.data;
    // });
  }

  void fetchTransaksiTPS(var data) async {
    transaksiTps = [];
    transaksiJenis.add(data);
    notifyListeners();
  }

  void fetchTransaksiJenis(var data){
    transaksiJenis = [];
    transaksiJenis.add(data);
    notifyListeners();
  }

  void addKurangiTps(Map<String, dynamic> data){
    kurangiTpsItem.add(data);
    notifyListeners();
  }

  void clearKurangiItem(){
    kurangiTpsItem = [];
    notifyListeners();
  }

  void clearTps(){
    items = [];
  }

  getBerat(){
    berat = 0;
    for (var i = 0; i < kurangiTpsItem.length; i++) {
      print(int.parse(kurangiTpsItem[i]['berat']) );
      berat = berat + int.parse(kurangiTpsItem[i]['berat']);
    }
    print(berat);
    if (berat != null) {
    return berat;
    } else {
      return 0;
    }
  }

  getVolume(){
    volume = 0;
    for (var i = 0; i < kurangiTpsItem.length; i++) {
      print('ini volume ${kurangiTpsItem[i]['volume']}');
      print('ini panjang item ${kurangiTpsItem.length}');
      volume += int.parse(kurangiTpsItem[i]['volume']);
    }
    print('$volume = volume');
    if (volume != null) {
    return volume;
      
    } else {
      return 0;
    }
  }

}
