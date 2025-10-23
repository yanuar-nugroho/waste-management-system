import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/ringkasan-pilahan/body_list_ringkasan_pilahan.dart';
import 'package:neraca_limbah_pelindo/component/ringkasan-pilahan/header_pilahan.dart';
import 'package:neraca_limbah_pelindo/provider/add_pilahan_provider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';

import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';

class RingkasanPilahan extends StatelessWidget {
  String transaksi_id;
  String no_transaksi;
  RingkasanPilahan({this.transaksi_id, this.no_transaksi});

  ProgressDialog pr;
  Map<String, dynamic> data = {};

  @override
  Widget build(BuildContext context) {
    final addPilahanProvider = Provider.of<AddPilahanProvider>(context);
    pr = ProgressDialog(context, type: ProgressDialogType.Normal);
    pr.style(
        message: 'Tunggu sebentar ...',
        progressWidget: CircularProgressIndicator(),
        progressTextStyle: TextStyle(
          color: Theme.of(context).primaryColor,
        ));
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            'Ringkasan - $no_transaksi',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          iconTheme: Theme.of(context).iconTheme,
        ),
        floatingActionButton: FlatButton(
            onPressed: () {
              pr.show();
              data['id_transaksi'] = transaksi_id;
              for (var i = 0;
                  i < addPilahanProvider.items.values.toList().length;
                  i++) {
                data['id_kategori[$i]'] =
                    addPilahanProvider.items.values.toList()[i].idKategori;
                data['id_jenis[$i]'] =
                    addPilahanProvider.items.values.toList()[i].idJenis;
                data['jumlah[$i]'] =
                    addPilahanProvider.items.values.toList()[i].jumlah.toString();
                data['satuan[$i]'] =
                    addPilahanProvider.items.values.toList()[i].satuanId;
              }
              print(data);
              Services().postApi('pilahan-save', data).then((val) {
                pr.hide();
                print(val);
                if (val['api_status'] != 1) {
                  showDialog(
                      barrierDismissible: false,
                      context: context,
                      child: AlertDialog(
                        title: Text('Something Wrong'),
                        content: Text('${val['api_message']}'),
                        actions: <Widget>[
                          FlatButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text('Ok'))
                        ],
                      ));
                } else {
                  showDialog(
                      barrierDismissible: false,
                      context: context,
                      child: AlertDialog(
                        // title: Text('${val['api_message']}', style: TextStyle(fontWeight: FontWeight.bold),),
                        content: Text(
                          'Data berhasil disimpan',
                          textAlign: TextAlign.center,
                        ),
                        actions: <Widget>[
                          FlatButton(
                              onPressed: () {
                                addPilahanProvider.clear();
                                Navigator.pushNamedAndRemoveUntil(
                                    context, '/main', (Route route) => false);
                              },
                              child: Text('Ok'))
                        ],
                      ));
                }
              });
            },
            child: Container(
              width: MediaQuery.of(context).size.width * 0.3,
              height: MediaQuery.of(context).size.height * 0.1,
              decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(5)),
              alignment: Alignment.center,
              child: Text('Simpan',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold)),
            )),
        body: Stack(
          children: <Widget>[
            ListRingkasanPengurangan(transaksi_id: transaksi_id),
            HeaderRingkasanPengurangan(),
          ],
        ));
  }
}
