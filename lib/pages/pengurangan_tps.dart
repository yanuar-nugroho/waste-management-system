import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/pengurangan-tps/bottom_information.dart';
import 'package:neraca_limbah_pelindo/component/pengurangan-tps/header_pengurangan.dart';
import 'package:neraca_limbah_pelindo/component/pengurangan-tps/list_sampah.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:provider/provider.dart';

class PenguranganTPS extends StatefulWidget {
  String nama_tps, id_tps;

  PenguranganTPS({this.nama_tps, this.id_tps});

  @override
  _PenguranganTPSState createState() => _PenguranganTPSState();
}

class _PenguranganTPSState extends State<PenguranganTPS> {


  @override
  Widget build(BuildContext context) {
  final provider = Provider.of<TPSProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Pengurangan TPS',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: Theme.of(context).iconTheme,
        actions: <Widget>[IconButton(icon: Icon(Icons.refresh), onPressed: (){
          provider.clearKurangiItem();
        })],
      ),
      body: Column(
        children: <Widget>[
          HeaderPengurangan(nama_tps: widget.nama_tps),
          ListSampah(),
          BottomPengrangan(id_tps: widget.id_tps),
        ],
      ),
    );
  }
}
