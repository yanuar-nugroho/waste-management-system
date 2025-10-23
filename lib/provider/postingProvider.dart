import 'package:flutter/foundation.dart';

class PilahanProvider extends ChangeNotifier{
  List<Map<String, dynamic>> items = [];
  int berat = 0;
  int volume = 0;

  getBerat(){
    berat = 0;
    for (var i = 0; i < items.length; i++) {
      print(int.parse(items[i]['berat']) );
      berat = berat + int.parse(items[i]['berat']);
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
    for (var i = 0; i < items.length; i++) {
      print('ini volume ${items[i]['volume']}');
      print('ini panjang item ${items.length}');
      volume += int.parse(items[i]['volume']);
    }
    print('$volume = volume');
    if (volume != null) {
    return volume;
      
    } else {
      return 0;
    }
  }

  addItem(Map<String, dynamic> item){
    items.add(item);
    notifyListeners();
  }

}