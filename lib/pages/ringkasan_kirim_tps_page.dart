import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/models/antrian_pilahan_model.dart';
import 'package:neraca_limbah_pelindo/models/to-tps.dart';
import 'package:neraca_limbah_pelindo/models/tps_model.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RingkasanKirimTPS extends StatelessWidget {
  List<ToTPSModel> data;
  List datas;
  TPS tpsSelected;
  var tps;
  String waktu;
  RingkasanKirimTPS({this.datas, this.tps, this.waktu});

  Map<String, dynamic> body = {};
  SharedPreferences pref;
  ProgressDialog pr;

  double getBerat(List datas) {
    double total = 0;
    for (var i = 0; i < datas.length; i++) {
      // total += double.parse(datas[i]['berat']);
    }
    return total;
  }

  double getVolume(List datas) {
    double total = 0;
    for (var item in datas) {
      // total += double.parse(item['volume']);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    print(datas);
    pr = ProgressDialog(context);
    pr.style(
      message: 'Tunggu sebentar ...',
      progressWidget: CircularProgressIndicator(),
      progressTextStyle: TextStyle(
        color: Theme.of(context).primaryColor,
      )
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Ringkasan",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        // crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          Center(
            child: Container(
              height: MediaQuery.of(context).size.height * 0.6,
              width: MediaQuery.of(context).size.width * 0.8,
              decoration: BoxDecoration(boxShadow: [
                BoxShadow(
                  color: Colors.grey[400],
                  blurRadius: 7,
                  offset: Offset(0, 0),
                )
              ], color: Colors.white, borderRadius: BorderRadius.circular(9)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: <Widget>[
                        Container(
                          child: Text('Jumlah'),
                        ),
                        Column(
                          children: List.generate(datas.length > 2 ? 2 : datas.length, (i){
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(datas[i]['nama_jenis']),
                                Text(datas[i]['jumlah']),
                              ],
                            ); 
                          }),
                        ),
                        datas.length > 2 ? Text('dan ${datas.length - 2} lainnya ...') : Container(),
                      ],
                    ),
                  ),
                  Divider(),
                  Container(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                          child: Text(tps['nama_tps']),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text('Berat'),
                            Text('${tps['sisa_berat']} KG')
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text('Volume'),
                            Text('${tps['sisa_volume']} L')
                          ],
                        )
                      ],
                    ),
                  ),
                  Divider(),
                  Container(
                    padding: EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[Text('Waktu'), Text('${waktu}')],
                    ),
                  ),
                ],
              ),
            ),
          ),
          FlatButton(
            onPressed: () async {
              pr.show();
              pref = await SharedPreferences.getInstance();
              body['waktu'] = waktu;
              body['id_tps'] = tps['id_tps'];

              for (var i = 0; i < datas.length; i++) {
                body['id_sub_transaksi[$i]'] = datas[i]['id_sub_transaksi'];
              }
              print(body);
              Services().postApi('to-tps',body).then((val) {
                print(val);
                pr.hide();
                if (val['api_status'] != 1) {
                  showDialog(
                      context: context,
                      child: AlertDialog(
                        title: Text('Something Wrong'),
                        content: Text(val['api_message']),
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
                      context: context,
                      child: AlertDialog(
                        content: SizedBox(height: MediaQuery.of(context).size.height * 0.1 ,child: Center(child: Text(val['api_message'], style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),))),
                        actions: <Widget>[
                          FlatButton(
                              onPressed: () {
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
              height: MediaQuery.of(context).size.height * 0.08,
              width: MediaQuery.of(context).size.width * 0.6,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(50)),
              child: Text(
                'Kirim',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ),
            ),
          )
        ],
      ),
    );
  }
}
