import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/ringkasan-pengurangan/ringkasan_pengurangan.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:provider/provider.dart';

class ListRingkasanPengurangan extends StatelessWidget {
  String id_tps;

  // ListRingkasanPengurangan({this.id_tps});
  List jenis = [
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
    'Organik',
    'Non Organik',
  ];

  String waktu;

  ListRingkasanPengurangan({this.waktu, this.id_tps});

  @override
  Widget build(BuildContext context) {
    final tpsprovider = Provider.of<TPSProvider>(context);
    return Column(
      children: <Widget>[
        Container(
          height: MediaQuery.of(context).size.height * 0.64,
                  child: Padding(
            padding:
                EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.02),
            child: SingleChildScrollView(
              child: Center(
                child: DataTable(
                    columns: <DataColumn>[
                      DataColumn(label: Text('Jenis')),
                      DataColumn(label: Text('Berat')),
                      DataColumn(label: Text('Volume')),
                    ],
                    rows: List<DataRow>.generate(tpsprovider.kurangiTpsItem.length, (i) {
                      return DataRow(cells: <DataCell>[
                        DataCell(Text(tpsprovider.kurangiTpsItem[i]['nama_jenis'].toString())),
                        DataCell(Text('${tpsprovider.kurangiTpsItem[i]['berat']} KG')),
                        DataCell(Text('${tpsprovider.kurangiTpsItem[i]['volume']} L')),
                      ]);
                    })),
              ),
            ),
          ),
        ),
        Container(
          // alignment: Alignment.bottomCenter,
          // padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.02),
                    height: MediaQuery.of(context).size.height * 0.25,
          child: BottomRingkasanPengrangan(waktu: waktu, id_tps: id_tps,),
        )
      ],
    );
  }
}
