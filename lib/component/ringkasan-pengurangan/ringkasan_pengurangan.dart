import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:neraca_limbah_pelindo/pages/ringkasan_pengurangan_sampah.dart';

class BottomRingkasanPengrangan extends StatelessWidget {
  Map<String, dynamic> body = {};
  SharedPreferences preferences;
  String waktu;
  ProgressDialog pr;
  String id_tps;

  BottomRingkasanPengrangan({this.waktu, @required this.id_tps});

  @override
  Widget build(BuildContext context) {
    final tpsprovider = Provider.of<TPSProvider>(context);

    pr = ProgressDialog(context, type: ProgressDialogType.Normal);
    pr.style(
        message: 'Tunggu sebentar ...',
        progressWidget: CircularProgressIndicator(),
        progressTextStyle: TextStyle(
          color: Theme.of(context).primaryColor,
        ));

    return Container(
      height: MediaQuery.of(context).size.height * 0.2,
      padding: EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.white, boxShadow: [
        BoxShadow(color: Colors.grey, offset: Offset(0, -6), blurRadius: 6)
      ]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Container(
            child: Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    buildText('Total Berat'),
                    buildText(':\ ${tpsprovider.getBerat()} KG'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    buildText('Total Volume'),
                    buildText(':\t ${tpsprovider.getVolume()} L'),
                  ],
                ),
              ],
            ),
          ),
          FlatButton(
              onPressed: () async {
                pr.show();
                print(DateTime.now());
                // Navigator.push(context, MaterialPageRoute(builder: (ctx)=>RingkasanPengurangan()));
                preferences = await SharedPreferences.getInstance();
                body['token'] = preferences.getString('token');
                body['waktu'] = waktu;
                body['id_tps'] = id_tps;
                for (var i = 0; i < tpsprovider.kurangiTpsItem.length; i++) {
                  body['id_jenis[$i]'] =
                      tpsprovider.kurangiTpsItem[i]['id_jenis'];
                  body['volume[$i]'] =
                      tpsprovider.kurangiTpsItem[i]['volume'];
                  body['berat[$i]'] =
                      tpsprovider.kurangiTpsItem[i]['berat'];
                }
                print(body);
                Services().postApi('out-tps', body).then((val) {
                  print(val);
                  pr.hide();
                  if (val['api_status'] == 1) {
                    showDialog(
                        context: context,
                        child: AlertDialog(
                          content: Text('${val['api_message']}'),
                          actions: <Widget>[
                            FlatButton(
                                onPressed: () {
                                  tpsprovider.clearKurangiItem();
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                },
                                child: Text('Ok'))
                          ],
                        ));
                  }else{
                    showDialog(context: context, child: AlertDialog(title: Text('Something wrong'),content: Text('${val['api_message']}'), actions: <Widget>[FlatButton(onPressed: ()=>Navigator.pop(context), child: Text('Ok'))],));
                  }
                });
              },
              child: Container(
                  child: Container(
                height: MediaQuery.of(context).size.height * 0.08,
                width: MediaQuery.of(context).size.width * 0.6,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.09),
                decoration: BoxDecoration(
                  // border: Border.all(color: Theme.of(context).primaryColor, width: 3),
                  borderRadius: BorderRadius.circular(50),
                  color: Theme.of(context).primaryColor,
                ),
                child: Text('Kurangi',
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
