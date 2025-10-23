import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/models/pilahan_model.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';

class PilihJadwalLokasi extends StatefulWidget {
  String nama_lokasi;
  String id_lokasi;

  PilihJadwalLokasi({this.id_lokasi, this.nama_lokasi});
  @override
  PilihJadwalLokasiState createState() => PilihJadwalLokasiState();
}

class PilihJadwalLokasiState extends State<PilihJadwalLokasi> {
  String waktu = 'Waktu';
  String tanggal;
  String jam;
  ProgressDialog pr;

  Map data = {};

  List<PilahanModel> datas = [];

  @override
  Widget build(BuildContext context) {
    final initProvider = Provider.of<InitProvider>(context);
    pr = ProgressDialog(context, type: ProgressDialogType.Normal);
    pr.style(
        message: 'Tunggu sebentar ...',
        progressWidget: CircularProgressIndicator(),
        progressTextStyle: TextStyle(
          color: Theme.of(context).primaryColor,
        ));
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "${widget.nama_lokasi}",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),
      body: FutureBuilder(
          // future: Services().getListJadwalLokasi(widget.id_lokasi),
          future:
              Services().getApi('list-jadwal', 'id_lokasi=${widget.id_lokasi}'),
          initialData: data,
          builder: (context, jadwal) {
            // print(data);
            // print(jadwal.data);
            data = jadwal.data;
            if (data.isNotEmpty) {
              if (data['data'] == null) {
                return Center(
                  child: Text('Tidak Ada Data'),
                );
              } else {
                return ListView.separated(
                    itemBuilder: (context, i) {
                      return FlatButton(
                        padding: EdgeInsets.all(0),
                        onPressed: () {
                          showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                final initProvider =
                                    Provider.of<InitProvider>(context);
                                return Container(
                                  padding: EdgeInsets.all(20),
                                  height:
                                      MediaQuery.of(context).size.height * 0.4,
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: <Widget>[
                                      Container(
                                        padding:
                                            EdgeInsets.fromLTRB(0, 10, 0, 20),
                                        child: Text(
                                          'Waktu Pengambilan',
                                          style: TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                      FlatButton(
                                        onPressed: () {
                                          print(DateTime.now().day);
                                          showTimePicker(
                                            context: context,
                                            initialTime: TimeOfDay.now(),
                                          ).then((val) {
                                            if (val != null) {
                                              if (val.hour < 10 &&
                                                  val.minute < 10) {
                                                setState(() {
                                                  jam =
                                                      '0${val.hour}:0${val.minute}:00';
                                                });
                                              } else if (val.minute < 10) {
                                                setState(() {
                                                  jam =
                                                      '${val.hour}:0${val.minute}:00';
                                                });
                                              } else if (val.hour < 10) {
                                                setState(() {
                                                  jam =
                                                      '0${val.hour}:${val.minute}:00';
                                                });
                                              } else {
                                                setState(() {
                                                  jam =
                                                      '${val.hour}:${val.minute}:00';
                                                });
                                              }
                                              if (DateTime.now().month < 10 &&
                                                  DateTime.now().day < 10) {
                                                setState(() {
                                                  tanggal =
                                                      '${DateTime.now().year}-0${DateTime.now().month}-0${DateTime.now().day}';
                                                });
                                              } else if (DateTime.now().month <
                                                  10) {
                                                tanggal =
                                                    '${DateTime.now().year}-0${DateTime.now().month}-${DateTime.now().day}';
                                              } else if (DateTime.now().day <
                                                  10) {
                                                tanggal =
                                                    '${DateTime.now().year}-${DateTime.now().month}-0${DateTime.now().day}';
                                              } else {
                                                tanggal =
                                                    '${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}';
                                              }
                                              setState(() {
                                                waktu = '${tanggal} ${jam}';
                                                initProvider.addWaktu(waktu);
                                                print(initProvider.waktu);
                                              });
                                            }
                                          });
                                          print(waktu);
                                        },
                                        child: Container(
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.07,
                                          padding: EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                              border: Border.all(),
                                              borderRadius:
                                                  BorderRadius.circular(6)),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: <Widget>[
                                              Text(
                                                  'Waktu ${initProvider.waktu}'),
                                              Icon(Icons.date_range),
                                            ],
                                          ),
                                        ),
                                      ),
                                      FlatButton(
                                        onPressed: () {
                                          print(waktu);
                                          if (waktu == null ||
                                              waktu == '' ||
                                              waktu == 'pilih' ||
                                              waktu == 'Waktu' ||
                                              waktu == 'Waktu' ||
                                              initProvider.waktu == '' ||
                                              initProvider.waktu.isEmpty) {
                                            showDialog(
                                                context: context,
                                                child: AlertDialog(
                                                  title: Text('waktu kosong'),
                                                  content: Text(
                                                      'Harap pilih waktu terlebih dahulu'),
                                                  actions: <Widget>[
                                                    FlatButton(
                                                        onPressed: () =>
                                                            Navigator.pop(
                                                                context),
                                                        child: Text('Ok'))
                                                  ],
                                                ));
                                          } else {
                                            pr.show();
                                            Services().postApi('ambil-save', {
                                              'id_lokasi': widget.id_lokasi,
                                              'id_jadwal': jadwal.data['data'][i]['id_jadwal'],
                                              'waktu': waktu,
                                            }).then((val) {
                                              pr.hide();
                                              if (val['api_status'] == 1) {
                                                showDialog(
                                                    context: context,
                                                    child: AlertDialog(
                                                      title: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        height: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.1,
                                                        child: Text(
                                                            '${val['api_message']}'),
                                                      ),
                                                      content: Container(
                                                        height: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.15,
                                                        child: Center(
                                                          child: Text(
                                                            'No.Sampah\n${val['no_sampah']}',
                                                            textAlign: TextAlign
                                                                .center,
                                                          ),
                                                        ),
                                                      ),
                                                      actions: <Widget>[
                                                        FlatButton(
                                                            onPressed: () {
                                                              initProvider
                                                                  .clearWaktu();
                                                              Navigator.pop(
                                                                  context);

                                                              Navigator.pop(
                                                                  context);
                                                              Navigator.pop(
                                                                  context);
                                                            },
                                                            child: Text('Ok'))
                                                      ],
                                                    ));
                                              } else {
                                                showDialog(
                                                    context: context,
                                                    child: AlertDialog(
                                                      title:
                                                          Text('Ada Kesalahan'),
                                                      content: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        height: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.1,
                                                        child: Text(
                                                            '${val['api_message']}'),
                                                      ),
                                                      actions: <Widget>[
                                                        FlatButton(
                                                            onPressed: () {
                                                              initProvider
                                                                  .clearWaktu();
                                                              Navigator.pop(
                                                                  context);
                                                            },
                                                            child: Text('Ok'))
                                                      ],
                                                    ));
                                              }
                                            });
                                          }
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.08,
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.6,
                                          decoration: BoxDecoration(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                              borderRadius:
                                                  BorderRadius.circular(50)),
                                          child: Text(
                                            'Ok',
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
                          padding: EdgeInsets.all(10),
                          height: MediaQuery.of(context).size.height * 0.1,
                          child: ListTile(
                            title:
                                Text('${jadwal.data['data'][i]['nama_tipe']}'),
                            trailing:
                                Text('${jadwal.data['data'][i]['waktu']}'),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, i) => Divider(),
                    itemCount: jadwal.data['data'].length);
              }
            } else {
              return Container(
                width: MediaQuery.of(context).size.width * 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: <Widget>[
                    Container(
                      margin: EdgeInsets.all(20),
                      child: Text('Tunggu Sebentar'),
                    ),
                    CircularProgressIndicator()
                  ],
                ),
              );
            }
          }),
    );
  }
}
