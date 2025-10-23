import 'package:flutter/material.dart';

class ItemListSampah extends StatelessWidget {
  String jenis, berat, volume;
  ItemListSampah({
    this.berat, this.jenis, this.volume
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.07,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          Text(jenis.toString()),
          Text('$berat KG'),
          Text('$volume L'),
        ],
      ),
    );
  }
}