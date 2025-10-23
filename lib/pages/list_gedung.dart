import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/kirim-tps/list_antrian.dart';
import 'package:neraca_limbah_pelindo/component/list-gedung/listing_gedung.dart';
import 'package:neraca_limbah_pelindo/component/list-gedung/send_button.dart';
import 'package:neraca_limbah_pelindo/component/list-gedung/top_button.dart';

class ListGedung extends StatefulWidget {
  @override
  _ListGedungState createState() => _ListGedungState();
}

class _ListGedungState extends State<ListGedung> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'List Gedung',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: Theme.of(context).iconTheme,
      ),
      body: Column(
          children: <Widget>[
            // BuildTopButton(),
            ListingGedung(),
            // SendButton(),
          ],
        ),
    );
  }
}