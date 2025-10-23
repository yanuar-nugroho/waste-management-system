import 'package:flutter/foundation.dart';
import 'package:neraca_limbah_pelindo/models/antrian_pilahan_model.dart';
import 'package:neraca_limbah_pelindo/models/pilahan_model.dart';

import 'package:neraca_limbah_pelindo/services/services.dart';

class itemPostModel{
  String id_lokasi;
  String id_tipe;
  int berat;
  int volume;
  String nama_tipe;

  itemPostModel({this.id_lokasi, this.id_tipe, this.nama_tipe, this.berat, this.volume});

}

class PilahanProvider extends ChangeNotifier {
  List<ListPilahan> items = [];
  List<Map<String, dynamic>> postItems = [];

  Map<String, itemPostModel> itemPost = {};


  int berat = 0;
  int volume = 0;

  getBerat() {
    berat = 0;
    for (var i = 0; i < items.length; i++) {
      // print(int.parse(postItems[i]['berat']) );
      berat = berat + itemPost.values.toList()[i].berat;
    }
    // print(berat);
    if (berat != null) {
      return berat;
    } else {
      return 0;
    }
  }

  getVolume() {
    volume = 0;
    for (var i = 0; i < items.length; i++) {
      // print('ini volume ${postItems[i]['volume']}');
      // print('ini panjang item ${postItems.length}');
      volume += itemPost.values.toList()[i].volume;
    }
    // print('$volume = volume');
    if (volume != null) {
      return volume;
    } else {
      return 0;
    }
  }

  getpostBerat() {
    berat = 0;
    for (var i = 0; i < itemPost.length; i++) {
      // print(int.parse(postItems[i]['berat']) );
      berat = berat + itemPost.values.toList()[i].berat;
    }
    // print(berat);
    if (berat != null) {
      return berat;
    } else {
      return 0;
    }
  }

  getpostVolume() {
    volume = 0;
    for (var i = 0; i < itemPost.length; i++) {
      // print('ini volume ${postItems[i]['volume']}');
      // print('ini panjang item ${postItems.length}');
      volume += itemPost.values.toList()[i].volume;
    }
    // print('$volume = volume');
    if (volume != null) {
      return volume;
    } else {
      return 0;
    }
  }


  additemPost(
    String id_lokasi,
  String id_tipe,
  int berat,
  int volume,
  String nama_tipe,
  ){
    if (itemPost.containsKey(id_tipe)) {
      print(nama_tipe);
      itemPost.update(id_tipe, (currentCart)=>itemPostModel(
        id_tipe: currentCart.id_tipe,
        nama_tipe: currentCart.nama_tipe,
        berat: currentCart.berat + berat,
        volume: currentCart.volume + volume,
      ));
      print(itemPost.values.toList()[0].nama_tipe);
    }else{
      print(nama_tipe);
      itemPost.putIfAbsent(id_tipe, ()=>itemPostModel(
        id_tipe: id_tipe,
        berat: berat,
        volume: volume,
        nama_tipe: nama_tipe,
      ));
      // print(itemPost[0].nama_tipe);
    }
    notifyListeners();
  }

  clearItemPost(){
    itemPost.clear();
    notifyListeners();
  }


  addItem(Map<String, dynamic> item) {
    print('executed');
    if (postItems.length == 0) {
      postItems.add(item);
    } else {
      for (var i = 0; i < postItems.length; i++) {
        if (postItems[i]['id_jenis'] == item['id_jenis']) {
          print('executed 1');
          postItems[i]['berat'] = postItems[i]['berat'] + item['berat'];
          postItems[i]['volume'] = postItems[i]['volume'] + item['volume'];
          break;
        }else{
          if(postItems[i]['id_jenis'] != item['id_jenis']){
          print('executed 3');

        }else if(postItems[i+1]['id_jenis'] == item['id_jenis']){
          print('executed 2');
          postItems[i+1]['berat'] = postItems[i]['berat'] + item['berat'];
          postItems[i+1]['volume'] = postItems[i]['volume'] + item['volume'];
          break;
        }
        }
      }
    }
    print(postItems.length);
    notifyListeners();
  }

  clearPostItems() {
    postItems = [];
    notifyListeners();
  }

  void fetchPilahan() {
    // Services().getPilahan().then((val) {
    //   if (val.api_status == 1) {
    //     for (var item in val.data) {
    //     items.add(item);
    //   }
    //   }
    //   // print(items.length);
    // });
  }
}
