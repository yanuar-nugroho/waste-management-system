import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/kirim-tps/list_antrian.dart';
import 'package:neraca_limbah_pelindo/component/kirim-tps/send_button.dart';
import 'package:neraca_limbah_pelindo/component/kirim-tps/top_button.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:neraca_limbah_pelindo/provider/kirim-tps-provider.dart';
import 'package:provider/provider.dart';

class KirimTps extends StatefulWidget {
  @override
  _KirimTpsState createState() => _KirimTpsState();
}

class _KirimTpsState extends State<KirimTps> {
  bool isAllChecked = false;

  @override
  Widget build(BuildContext context) {
    final tpsProvider = Provider.of<TPSProvider>(context);
    // tpsProvider.fetchTransaksiTPS(items);
    final kirimTpsProvider = Provider.of<KirimTPSProvider>(context);
    // kirimTpsProvider.clearItems();
    kirimTpsProvider.fetchToTps();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Kirim Ke TPS',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: Theme.of(context).iconTheme,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          BuildTopButton(),
          ListAntrian(),
          SendButton(),
        ],
      ),
    );
  }
}
