import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/ringkasan-pengurangan/body_list_ringkasan_pengurangan.dart';
import 'package:neraca_limbah_pelindo/component/ringkasan-pengurangan/header_pengurangan.dart';

class RingkasanPengurangan extends StatelessWidget {
  String id_tps;
  String waktu;

  RingkasanPengurangan({this.waktu, this.id_tps});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Ringkasan',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: Theme.of(context).iconTheme,
      ),
      body: Stack(
        children: <Widget>[
          ListRingkasanPengurangan(waktu : waktu, id_tps:id_tps),
      HeaderRingkasanPengurangan(),
        ],
      )
    );
  }
}
