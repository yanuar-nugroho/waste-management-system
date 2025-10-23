import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/ambil-sampah-component/form_ambil_sampah.dart';

class AmbilSampah extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ambil Sampah', style: TextStyle(color: Colors.white),),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          FormpAmbilSampah()
        ],
      ),
    );
  }
}