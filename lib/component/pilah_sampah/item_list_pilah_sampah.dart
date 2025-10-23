import 'package:flutter/material.dart';

class ItemListPilahan extends StatelessWidget {
  String noPilahan, namaLokasi, waktu, namaTipe;

  ItemListPilahan({this.namaLokasi, this.namaTipe, this.noPilahan, this.waktu});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: <Widget>[
            Text(noPilahan),
          ],
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(namaLokasi),
            SizedBox(width: 10,),
            Text(waktu),
          ],
        ),
      ),
      trailing: Text(namaTipe),
    );
  }
}
