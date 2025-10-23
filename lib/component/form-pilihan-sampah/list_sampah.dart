import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/pengurangan-tps/item_list_sampah.dart';
import 'package:neraca_limbah_pelindo/provider/add_pilahan_provider.dart';
import 'package:neraca_limbah_pelindo/provider/pilahanProvider.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:provider/provider.dart';

class ListSampah extends StatelessWidget {
  String jenis;
  @override
  Widget build(BuildContext context) {
    final tpsprovider = Provider.of<TPSProvider>(context);
    final pilahanProvider = Provider.of<PilahanProvider>(context);
    final addPilahanProvider = Provider.of<AddPilahanProvider>(context);
    print(tpsprovider.kurangiTpsItem.length);
    print(pilahanProvider.itemPost.length);
    return Container(
      height: MediaQuery.of(context).size.height * 0.26,
      margin: EdgeInsets.only(top: 10),
      child: SingleChildScrollView(
        child: Column(
          children: List.generate(
            addPilahanProvider.pilahanItem.isNotEmpty
                ? addPilahanProvider.pilahanItem.length
                : 1,
            (i) {
              print('ini i : $i');
              // print(pilahanProvider.postItems.isEmpty);
              if (addPilahanProvider.pilahanItem.length == 0) {
                return Container(
                  alignment: Alignment.center,
                  // child: Text('Tambahkan Pilahan'),
                );
              } else {
                return Container(
                  padding: EdgeInsets.all(20),
                  color: (i % 2) == 0 ? Colors.white : Colors.grey[300],
                  // child: Text('${pilahanProvider.itemPost.values.toList()[i].nama_tipe}'),
                  child: ItemListSampah(
                    kategori: addPilahanProvider.pilahanItem.values
                        .toList()[i]
                        .namaKategori,
                    jumlah: addPilahanProvider.pilahanItem.values
                        .toList()[i]
                        .jumlah.toString(),
                    jenis:
                        addPilahanProvider.pilahanItem.values.toList()[i].namaJenis,
                    satuan: addPilahanProvider.pilahanItem.values
                        .toList()[i]
                        .satuan
                        .toString(),
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
