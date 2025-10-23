import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/provider/kirim-tps-provider.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SendButton extends StatefulWidget {
  @override
  _SendButtonState createState() => _SendButtonState();
}

class _SendButtonState extends State<SendButton> {
  String value = 'pilih';
  String day, month, year;
  String waktu;
  String time = 'pilih';
  String id_tps;
  SharedPreferences preferences;
  String token;
  ProgressDialog pr;
  Map<String, dynamic> body = {};

  @override
  Widget build(BuildContext context) {

    pr = ProgressDialog(context, type: ProgressDialogType.Normal);
    pr.style(
      message: 'Tunggu sebentar ...',
      progressWidget: CircularProgressIndicator(),
      progressTextStyle: TextStyle(
        color: Theme.of(context).primaryColor,
      )
    );

    final tpsProvider = Provider.of<TPSProvider>(context);
    final kirmtpsprovider = Provider.of<KirimTPSProvider>(context);

    return Container(
      height: MediaQuery.of(context).size.height * 0.45,
      width: double.infinity,
      alignment: Alignment.center,
      // color: Colors.red,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
            padding: EdgeInsets.all(10),
            child: Text('Pilih TPS'),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(),
              borderRadius: BorderRadius.circular(5),
            ),
            child: DropdownButton(
                underline: Container(),
                hint: Container(
                  width: MediaQuery.of(context).size.width * 0.82,
                  child: Text(value),
                ),
                items: List.generate(
                  tpsProvider.listTps.length,
                  (i) => DropdownMenuItem(
                    child: Text('${tpsProvider.listTps[i].nama_tps}'),
                    value: '${tpsProvider.listTps[i].nama_tps}',
                  ),
                ),
                onChanged: (val) {
                  setState(() {
                    value = val;
                    for (var i = 0; i < tpsProvider.items.length; i++) {
                      if (tpsProvider.items[i].nama_tps == val) {
                        setState(() {
                          id_tps = tpsProvider.items[i].id_tps;
                        });
                      }
                    }
                  });
                }),
          ),
          Container(
            child: Text('Waktu'),
            padding: EdgeInsets.all(10),
          ),
          FlatButton(
            padding: EdgeInsets.all(0),
            onPressed: () {
              showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2050))
                  .then((val) {
                if (val != null) {
                  setState(() {
                    day = val.day >= 10 ? val.day.toString() : '0${val.day}';
                    month = val.month >= 10
                        ? val.month.toString()
                        : '0${val.month}';
                    year = val.year.toString();
                  });
                  print(val.toIso8601String());
                  showTimePicker(context: context, initialTime: TimeOfDay.now())
                      .then((val) {
                    print(val.format(context));
                    print(val.hour);
                    print(val.minute);
                    if (val.hour < 10) {
                      setState(() {
                        waktu = '0${val.hour}:${val.minute}:00';
                      });
                    } else if (val.minute < 10) {
                      setState(() {
                        waktu = '${val.hour}:0${val.minute}:00';
                      });
                    } else {
                      setState(() {
                        waktu = '${val.hour}:${val.minute}:00';
                      });
                    }
                    print(waktu);
                    setState(() {
                      time = '${year}-${month}-${day} ${waktu}';
                    });
                  });
                }
              });
            },
            child: Container(
              margin: EdgeInsets.only(
                  left: MediaQuery.of(context).size.width * 0.02),
              width: MediaQuery.of(context).size.width * 0.93,
              height: MediaQuery.of(context).size.height * 0.065,
              padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.03),
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text('$time'),
                  Icon(
                    Icons.date_range,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: FlatButton(
                  padding: EdgeInsets.all(0),
                  onPressed: () async {
                    pr.show();
                    preferences = await SharedPreferences.getInstance();
                    token = preferences.getString('token');
                    print(token);
                    setState(() {
                      body['id_tps'] = id_tps;
                      body['waktu'] = time;
                      body['token'] = token;
                      for (var i = 0; i < kirmtpsprovider.items.length; i++) {
                        body['id_sub_transaksi[$i]'] = kirmtpsprovider.items[i];
                      }
                    });
                    print(body);

                    Services().postApi('to-tps', body).then((value) {
                      print(value);
                      pr.hide();
                      if (value['api_status'] == 1) {
                        showDialog(
                          context: context,
                          child: AlertDialog(
                            // title: Text(value['api_message']),
                            content: Text(value['api_message']),
                            actions: <Widget>[
                              FlatButton(
                                onPressed: () {
                                  kirmtpsprovider.fetchToTps();
                                  Navigator.pushNamedAndRemoveUntil(
                                      context, '/main', (Route route) => false);
                                },
                                child: Text('OK'),
                              )
                            ],
                          ),
                        );
                      } else {
                        showDialog(
                          context: context,
                          child: AlertDialog(
                            // title: Text(value['api_message']),
                            content: Text(value['api_message']),
                            actions: <Widget>[
                              FlatButton(
                                onPressed: () {
                                  kirmtpsprovider.fetchToTps();
                                  Navigator.pop(context);
                                },
                                child: Text('OK'),
                              )
                            ],
                          ),
                        );
                      }
                    });
                  },
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.08,
                    width: MediaQuery.of(context).size.width * 0.5,
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Selanjutnya',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold),
                    ),
                  )),
            ),
          )
        ],
      ),
    );
  }
}
