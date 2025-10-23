import 'package:flutter/material.dart';

class HintText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          EdgeInsets.only(bottom: MediaQuery.of(context).size.height * 0.05),
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Hint :'),
          Text(
              '1. TAMBAH untuk membuat jadwal ambil sampah\n2.CENTANG apabila sampah sudah terambil dari lokasi')
        ],
      ),
    );
  }
}
