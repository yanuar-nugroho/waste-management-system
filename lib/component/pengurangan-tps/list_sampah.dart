import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/pengurangan-tps/item_list_sampah.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:provider/provider.dart';

class ListSampah extends StatelessWidget {
  String jenis;
  @override
  Widget build(BuildContext context) {
    final tpsprovider = Provider.of<TPSProvider>(context);
    print(tpsprovider.kurangiTpsItem.length);
    return Flexible(child: Container(
      margin: EdgeInsets.only(top: 10),
      child: ListView(
        children: List.generate(tpsprovider.kurangiTpsItem.isEmpty ? 1 : tpsprovider.kurangiTpsItem.length, (i){
          if (tpsprovider.kurangiTpsItem.length < 1) {
            // print(tpsprovider.kurangiTpsItem[i]);
            return Container(
              alignment: Alignment.center,
              // child: Text('Tambahkan Pilahan'),
            );
          }
          else{
            return Container(
          padding: EdgeInsets.all(20),
          color: (i%2) == 0 ? Colors.white : Colors.grey[300],
          // child: ItemListSampah(berat: tpsprovider.kurangiTpsItem[i]['berat'],jenis: tpsprovider.kurangiTpsItem[i]['nama_jenis'],volume: tpsprovider.kurangiTpsItem[i]['volume'],),
        );
          }
        },
      ),
    ),));
  }
}