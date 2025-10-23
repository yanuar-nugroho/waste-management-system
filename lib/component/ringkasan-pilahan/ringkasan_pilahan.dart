import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/provider/add_pilahan_provider.dart';
import 'package:neraca_limbah_pelindo/provider/pilahanProvider.dart';
import 'package:neraca_limbah_pelindo/provider/kirim-tps-provider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:neraca_limbah_pelindo/pages/ringkasan_pengurangan_sampah.dart';

class BottomRingkasanPengrangan extends StatelessWidget {
  ProgressDialog pr;

  String id_transaksi;
  Map<String, dynamic> body = {};

  SharedPreferences preferences;

  BottomRingkasanPengrangan({this.id_transaksi});
  @override
  Widget build(BuildContext context) {
    final totpsrovider = Provider.of<KirimTPSProvider>(context, listen: false);
    final addPilahanProvider = Provider.of<AddPilahanProvider>(context);
    pr = ProgressDialog(context, type: ProgressDialogType.Normal);
    pr.style(
        message: 'Tunggu sebentar ...',
        progressWidget: CircularProgressIndicator(),
        progressTextStyle: TextStyle(
          color: Theme.of(context).primaryColor,
        ));
    final pilahanProvider = Provider.of<PilahanProvider>(context);
    return Container(
      height: MediaQuery.of(context).size.height * 0.25,
      padding: EdgeInsets.symmetric(horizontal: 10),
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.white, boxShadow: [
        BoxShadow(color: Colors.grey, offset: Offset(0, -6), blurRadius: 6)
      ]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          // Container(
          //   child: Column(
          //     children: <Widget>[
          //       Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: <Widget>[
          //           buildText('Total Berat'),
          //           buildText('\t ${addPilahanProvider.getTotalBerat()} KG'),
          //         ],
          //       ),
          //       Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: <Widget>[
          //           buildText('Total Volume'),
          //           buildText('\t ${addPilahanProvider.getTotalVolume()} L'),
          //         ],
          //       ),
          //     ],
          //   ),
          // ),
          FlatButton(
              onPressed: () async {
                pr.show();
                preferences = await SharedPreferences.getInstance();
                body['id_transaksi'] = id_transaksi;
                body['berat_total'] = addPilahanProvider.getTotalBerat().toString();
                body['volume_total'] =
                    addPilahanProvider.getTotalVolume().toString();
                for (var i = 0; i < addPilahanProvider.pilahanItem.values.length; i++) {
                  body['id_jenis[$i]'] =
                      addPilahanProvider.pilahanItem.values.toList()[i].idJenis;
                  // body['berat[$i]'] = addPilahanProvider.pilahanItem.values
                  //     .toList()[i]
                  //     .berat
                  //     .toString();
                  // body['volume[$i]'] = addPilahanProvider.pilahanItem.values
                  //     .toList()[i]
                  //     .volume
                  //     .toString();
                  body['id_kategori[$i]'] = addPilahanProvider.pilahanItem.values.toList()[i].idKategori;
                }
                // Navigator.push(context, MaterialPageRoute(builder: (ctx)=>RingkasanPengurangan()));
                Services().postApi('pilahan-save',body).then((val) {
                  print(body);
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
                          content: Text('Data berhasil disimpan', textAlign: TextAlign.center,),
                          actions: <Widget>[
                            FlatButton(
                                onPressed: () {
                                  addPilahanProvider.clear();
                                  Navigator.pushNamedAndRemoveUntil(context, '/main', (Route route)=>false);
                                },
                                child: Text('Ok'))
                          ],
                        ));
                  }
                });
              },
              child: Container(
                  child: Container(
                height: MediaQuery.of(context).size.height * 0.09,
                width: MediaQuery.of(context).size.width * 0.6,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.09),
                decoration: BoxDecoration(
                  // border: Border.all(color: Theme.of(context).primaryColor, width: 3),
                  borderRadius: BorderRadius.circular(50),
                  color: Theme.of(context).primaryColor,
                ),
                child: Text('Simpan',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
              )))
        ],
      ),
    );
  }

  Widget buildText(String content) {
    return Container(
      padding: EdgeInsets.all(5),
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
