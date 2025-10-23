import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/detail-status-tps/header.dart';
import 'package:neraca_limbah_pelindo/component/detail-status-tps/list_sampah.dart';
import 'package:neraca_limbah_pelindo/component/status-tps/pengurangan_button.dart';
import 'package:percent_indicator/percent_indicator.dart';

class DetailStatusTPS extends StatelessWidget {
  double presentaseBerat;
  double presentaseVolume;
  String namaTps;
  String id_tps;

  DetailStatusTPS({this.namaTps, this.presentaseBerat, this.presentaseVolume, this.id_tps});
  @override
  Widget build(BuildContext context) {
    print(presentaseBerat);
    print(presentaseVolume);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Status TPS',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: Theme.of(context).iconTheme,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Header(presentaseBerat: presentaseBerat,presentaseVolume: presentaseVolume,name: namaTps,),
          Container(
            padding: EdgeInsets.all(15),
            child: Text('List Sampah', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),
            
            ),
          ListSampah(id_tps: id_tps,),
          PenguranganButton(nama_tps: namaTps,id_tps: id_tps),
        ],
      ),
    );
  }
}
