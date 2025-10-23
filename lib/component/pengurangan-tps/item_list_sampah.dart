import 'package:flutter/material.dart';

class ItemListSampah extends StatelessWidget {
  String jenis, satuan, jumlah, kategori;
  ItemListSampah({
    this.jumlah, this.jenis, this.satuan, this.kategori
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.07,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          Text(kategori),
          Text(jenis.toString()),
          Text(jumlah.toString()),
          Text(satuan.toString()),
        ],
      ),
    );
  }
}