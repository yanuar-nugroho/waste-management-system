import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/models/antrian_pilahan_model.dart';
import 'package:neraca_limbah_pelindo/models/to-tps.dart';
import 'package:neraca_limbah_pelindo/models/tps_model.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ringkasan_kirim_tps_page.dart';
import 'package:provider/provider.dart';

class ListTPSPage extends StatefulWidget {
  List<ToTPSModel> data;
  List datas;

  ListTPSPage({this.datas});

  @override
  _ListTPSPageState createState() => _ListTPSPageState();
}

class _ListTPSPageState extends State<ListTPSPage> {
  DataTPS dataTPS;

  String date, time, waktu;
  String nextPageUrl;
  List tps = [];
  ScrollController _controller = ScrollController();
  bool isLoading = true;

  ProgressDialog pr;
  Map<String, dynamic> body = {};
  SharedPreferences pref;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Services().getApi('list-tps', null).then((val) {
      print('val $val');
      if (val['api_status'] == 1) {
        setState(() {
          nextPageUrl = val['data']['next_page_url'];
        });
        for (var item in val['data']['data']) {
          setState(() {
            tps.add(item);
          });
        }
      }
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    print(tps.isEmpty);
    final initProvider = Provider.of<InitProvider>(context);
    pr = ProgressDialog(context);
    pr.style(
        message: 'Tunggu sebentar ...',
        progressWidget: CircularProgressIndicator(),
        progressTextStyle: TextStyle(
          color: Theme.of(context).primaryColor,
        ));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Pilih TPS",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),
      body: isLoading
          ? Container(
              color: Colors.grey[300],
              child: Center(child: CircularProgressIndicator()),
            )
          : tps.isEmpty
              ? Center(
                  child: Text('Not Found'),
                )
              : ListView.builder(
                  itemBuilder: (context, i) {
                    return FlatButton(
                        onPressed: () {
                          waktu = '';
                          initProvider.clearWaktu();
                          showModalBottomSheet(
                              context: context,
                              builder: (BuildContext context) {
                                final initProvider =
                                    Provider.of<InitProvider>(context);
                                return Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.5,
                                  padding: EdgeInsets.all(20),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      Text(
                                        'Pilih Tanggal',
                                        style: TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      FlatButton(
                                        onPressed: () {
                                          showDatePicker(
                                                  context: context,
                                                  initialDate: DateTime.now(),
                                                  firstDate: DateTime(2000),
                                                  lastDate: DateTime(2050))
                                              .then((val) {
                                            if (val != null) {
                                              if (val.day < 10 &&
                                                  val.month < 10) {
                                                setState(() {
                                                  date =
                                                      '${val.year}-0${val.month}-0${val.day}';
                                                });
                                              } else if (val.month < 10) {
                                                setState(() {
                                                  date =
                                                      '${val.year}-0${val.month}-${val.day}';
                                                });
                                              } else if (val.day < 10) {
                                                setState(() {
                                                  date =
                                                      '${val.year}-${val.month}-0${val.day}';
                                                });
                                              } else {
                                                setState(() {
                                                  date =
                                                      '${val.year}-${val.month}-${val.day}';
                                                });
                                              }
                                              showTimePicker(
                                                      context: context,
                                                      initialTime:
                                                          TimeOfDay.now())
                                                  .then((val) {
                                                if (val != null) {
                                                  if (val.hour < 10 &&
                                                      val.minute < 10) {
                                                    setState(() {
                                                      time =
                                                          '0${val.hour}:0${val.minute}:00';
                                                    });
                                                  } else if (val.hour < 10) {
                                                    setState(() {
                                                      time =
                                                          '0${val.hour}:${val.minute}:00';
                                                    });
                                                  } else if (val.minute < 10) {
                                                    setState(() {
                                                      time =
                                                          '${val.hour}:0${val.minute}:00';
                                                    });
                                                  } else {
                                                    setState(() {
                                                      time =
                                                          '${val.hour}:${val.minute}:00';
                                                    });
                                                  }
                                                  setState(() {
                                                    waktu = '$date $time';
                                                    initProvider
                                                        .addWaktu(waktu);
                                                  });
                                                }
                                              });
                                            }
                                          });
                                        },
                                        padding: EdgeInsets.all(0),
                                        child: Container(
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.07,
                                          padding: EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                              border: Border.all(),
                                              borderRadius:
                                                  BorderRadius.circular(5)),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: <Widget>[
                                              Text(
                                                  'Tanggal ${initProvider.time}'),
                                              Icon(Icons.date_range),
                                            ],
                                          ),
                                        ),
                                      ),
                                      FlatButton(
                                        onPressed: () async {
                                          pref = await SharedPreferences
                                              .getInstance();
                                          if (waktu == '') {
                                            showDialog(
                                                context: context,
                                                child: AlertDialog(
                                                  title: Text(
                                                    'Kesalahan',
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                  content: Text(
                                                      'Harap Pilih Waktu terlebih Dahulu'),
                                                  actions: <Widget>[
                                                    FlatButton(
                                                        onPressed: () =>
                                                            Navigator.pop(
                                                                context),
                                                        child: Text('Ok'))
                                                  ],
                                                ));
                                          } else {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        RingkasanKirimTPS(
                                                          datas: widget.datas,
                                                          tps: tps[i],
                                                          waktu: waktu,
                                                        )));
                                            // pr.show();
                                            // body['token'] = pref.getString('token');
                                            // body['waktu'] = waktu;
                                            // for (var i = 0; i < widget.data.length; i++) {
                                            //   body['id_sub_transaksi[$i]'] = widget.data[i];
                                            // }
                                            // Services().postKirimTPS(body);
                                          }
                                        },
                                        child: Container(
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.08,
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.7,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color:
                                                Theme.of(context).primaryColor,
                                            borderRadius:
                                                BorderRadius.circular(50),
                                          ),
                                          child: Text(
                                            'Selanjutnya',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 22),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              });
                        },
                        child: Container(
                          child: ListTile(
                            title: Text(tps[i]['nama_tps']),
                          ),
                        ));
                  },
                  itemCount: tps.length,
                ),
    );
  }
}
