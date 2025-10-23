import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/jadwal-ambil-sampah/hint_text.dart';
import 'package:neraca_limbah_pelindo/component/jadwal-ambil-sampah/list_jadwal.dart';
import 'package:neraca_limbah_pelindo/component/jadwal-ambil-sampah/top_bottom.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';

class JadwalAmbilSampah extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Services().getInitData();
    return Scaffold(
      appBar: AppBar(
        title: Text('Jadwal Ambil Sampah', style: TextStyle(color: Colors.white),),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),
      body: Column(
        children: <Widget>[
          TopButton(),
          ListJadwal(),
          // HintText()
        ],
      ),
    );
  }
}

