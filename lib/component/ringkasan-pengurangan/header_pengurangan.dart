import 'package:flutter/material.dart';

class HeaderRingkasanPengurangan extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.09,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: Colors.white, boxShadow: [
        BoxShadow(color: Colors.grey, offset: Offset(0, 3), blurRadius: 6)
      ]),
      child: DataTable(columns: <DataColumn>[
        DataColumn(label: buildTitle('Jenis')),
        DataColumn(label: buildTitle('Berat')),
        DataColumn(label: buildTitle('Volume')),
      ], rows: []),
    );
  }

  Widget buildTitle(String content) {
    return Container(
      // padding: EdgeInsets.all(5),
      child: Text(
        content,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
