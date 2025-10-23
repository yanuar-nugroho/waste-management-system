import 'package:flutter/material.dart';

class HeaderRingkasanPengurangan extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.09,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
      // margin: EdgeInsets.only(bottom: ),
      alignment: Alignment.center,
      decoration: BoxDecoration(color: Colors.white, boxShadow: [
        BoxShadow(color: Colors.grey, offset: Offset(0, 3), blurRadius: 6)
      ]),
      // child: DataTable(
      //   columns: <DataColumn>[
      //   DataColumn(label: buildTitle('Jenis')),
      //   DataColumn(label: buildTitle('Berat')),
      //   DataColumn(label: buildTitle('Volume')),
      // ], rows: []),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          buildTitle('Kategori'),
          buildTitle('Jenis'),
          buildTitle('Jumlah'),
          buildTitle('Satuan'),
        ],
      ),
    );
  }

  Widget buildTitle(String content) {
    return Container(
      // padding: EdgeInsets.all(5),
      child: Text(
        content,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
