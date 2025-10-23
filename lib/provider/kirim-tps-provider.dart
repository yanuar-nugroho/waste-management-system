import 'package:flutter/foundation.dart';
import 'package:neraca_limbah_pelindo/models/to-tps.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';

class KirimTPSProvider extends ChangeNotifier {
  List items = [];
  List<ToTPSModel> totpsitems = [];

  void addItem(String item) {
    items.add(item);
    print(items.length);
    notifyListeners();
  }

  void romoveItem(String item) {
    items.remove(item);
    print(items.length);
    notifyListeners();
  }

  void addAll(List items) {
    this.items = items;
    notifyListeners();
  }

  void removeAll() {
    items = [];
    notifyListeners();
  }

  void clearItems() {
    totpsitems = [];
    notifyListeners();
  }

  void fetchToTps() {
    Services().getApi('list-to-tps', null).then((val) {
      if (totpsitems.isEmpty) {
        for (var item in val['data']) {
          totpsitems.add(item);
        }
      } else if (totpsitems.length != val.data.length) {
        clearItems();
        for (var item in val.data) {
          totpsitems.add(item);
        }
      }
    });
    notifyListeners();
  }
}
