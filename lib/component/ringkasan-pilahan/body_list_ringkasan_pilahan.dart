import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/ringkasan-pilahan/ringkasan_pilahan.dart';
import 'package:neraca_limbah_pelindo/provider/add_pilahan_provider.dart';
import 'package:neraca_limbah_pelindo/provider/pilahanProvider.dart';
import 'package:provider/provider.dart';

class ListRingkasanPengurangan extends StatelessWidget {
  String transaksi_id;
  ListRingkasanPengurangan({this.transaksi_id});
  @override
  Widget build(BuildContext context) {
    final pilahanProvider = Provider.of<PilahanProvider>(context);
    final addPilahanProvider = Provider.of<AddPilahanProvider>(context);
    return Column(
        children: <Widget>[
          Container(
            color: Colors.white,
            height: MediaQuery.of(context).size.height * 0.63,
                    child: Padding(
              padding:
                  EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.02),
              child: SingleChildScrollView(
                child: Center(
                  child: DataTable(
                    // columnSpacing: MediaQuery.of(context).size.width * 0.25,
                      columns: <DataColumn>[
                        DataColumn(label: Text('Kategori')),
                        DataColumn(label: Text('Jenis')),
                        DataColumn(label: Text('Jumlah')),
                        DataColumn(label: Text('Satuan')),
                      ],
                      rows: List<DataRow>.generate(addPilahanProvider.pilahanItem.values.toList().length, (i) {
                        return DataRow(cells: <DataCell>[
                          DataCell(Text('${addPilahanProvider.pilahanItem.values.toList()[i].namaKategori}')),
                          DataCell(Text('${addPilahanProvider.pilahanItem.values.toList()[i].namaJenis}')),
                          DataCell(Text('${addPilahanProvider.pilahanItem.values.toList()[i].jumlah}')),
                          DataCell(Text('${addPilahanProvider.pilahanItem.values.toList()[i].satuan}')),
                        ]);
                      })),
                ),
              ),
            ),
          ),
          // Container(
          //   // alignment: Alignment.bottomCenter,
          //   // padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.02),
          //             // height: MediaQuery.of(context).size.height * 0.24,
          //             color: Colors.transparent,
          //   child: BottomRingkasanPengrangan(id_transaksi: transaksi_id,),
          // )
        ],
      );
  }
}
