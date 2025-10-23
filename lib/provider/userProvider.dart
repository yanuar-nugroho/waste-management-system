import 'package:flutter/foundation.dart';

class UserProvider extends ChangeNotifier{
  String nama;
  String privilege;

  void add(String valueNama, String valueprivilege){
    nama = valueNama;
    privilege = valueprivilege;

    print(nama);
    print(privilege);
    notifyListeners();
  }
}