import 'package:expandable_card/expandable_card.dart';
import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';

class ListingGedung extends StatefulWidget {
  @override
  _ListingGedungState createState() => _ListingGedungState();
}

class _ListingGedungState extends State<ListingGedung> {
  String value = 'Pilih';
  String jadwal;
  String day, month, year;
  String waktu;
  double height = 0;
  String time = 'pilih';
  String id_lokasi;

  ProgressDialog pr;

  List<String> selected = [];

  @override
  Widget build(BuildContext context) {
    pr = ProgressDialog(context, type: ProgressDialogType.Normal);
    pr.style(
        message: 'Tunggu sebentar ...',
        progressWidget: CircularProgressIndicator(),
        progressTextStyle: TextStyle(
          color: Theme.of(context).primaryColor,
        ));
    final initProvider = Provider.of<InitProvider>(context);
    print('katak');
    print(initProvider.lokasiItem.length);
    return Expanded(
      child: ExpandableCardPage(
        page: ListView(
          children: List.generate(
            initProvider.lokasi.length,
            (i) => FlatButton(
              padding: EdgeInsets.all(0),
              onPressed: () {
                id_lokasi = initProvider.lokasiItem[i].id_lokasi;
                if (height != 600) {
                  setState(() {
                    height = 600;
                  });
                } else {
                  setState(() {
                    height = 0;
                  });
                }
              },
              child: Container(
                color: (i % 2) == 0 ? Colors.grey[300] : Colors.white,
                child: ListTile(
                  title: Text('${initProvider.lokasiItem[i].nama_lokasi}'),
                ),
              ),
            ),
          ),
        ),
        expandableCard: ExpandableCard(
            minHeight: height,
            backgroundColor: Colors.white,
            children: <Widget>[
              Container(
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
                      child: Text('Pilih Jadwal'),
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
                            width: MediaQuery.of(context).size.width * 0.74,
                            child: Text(value),
                          ),
                          items: List.generate(
                            initProvider.jadwal.length,
                            (i) {
                              return DropdownMenuItem(
                                  child: Text(
                                      '${initProvider.jadwal[i].nama_tipe}'),
                                  value: initProvider.jadwal[i].nama_tipe);
                            },
                          ),
                          onChanged: (val) {
                            for (var item in initProvider.jadwal) {
                              if (item.nama_tipe == val) {
                                jadwal = item.id_jadwal;
                                break;
                              }
                            }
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
                            // print()
                            setState(() {
                              day = val.day >= 10
                                  ? val.day.toString()
                                  : '0${val.day}';
                              month = val.month >= 10
                                  ? val.month.toString()
                                  : '0${val.month}';
                              year = val.year.toString();
                            });
                            print(val.toIso8601String());
                            showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay.now())
                                .then((val) {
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
                        width: MediaQuery.of(context).size.width * 0.845,
                        height: MediaQuery.of(context).size.height * 0.062,
                        padding: EdgeInsets.symmetric(
                            horizontal:
                                MediaQuery.of(context).size.width * 0.03),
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
                          onPressed: () {
                            // Navigator.pushNamed(context, '/konfirmasi-tps');
                            pr.show();
                            print(time);
                            print(jadwal);
                            Services().postApi('ambil-save', {
                              'id_lokasi': id_lokasi,
                              'id_jadwal': jadwal,
                              'waktu': time,
                            }).then((val) {
                              print(val);
                              pr.hide();
                              if (val['api_status'] != 1) {
                                showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    child: AlertDialog(
                                      title: Text('Something wrong'),
                                      content: Container(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.1,
                                        child: Center(
                                          child: Text("K${val['api_message']}"),
                                        ),
                                      ),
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
                                    barrierDismissible: false,
                                    child: AlertDialog(
                                      title: Text('${val['api_message']}'),
                                      content: Container(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.1,
                                        child: Center(
                                          child: Text(
                                              "Kode Sampah\n${val['no_sampah']}"),
                                        ),
                                      ),
                                      actions: <Widget>[
                                        FlatButton(
                                            onPressed: () {
                                              Navigator.pushNamedAndRemoveUntil(
                                                  context,
                                                  '/main',
                                                  (Route route) => false);
                                            },
                                            child: Text('Ok'))
                                      ],
                                    ));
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
                              'Tambah',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ]),
      ),
    );
  }
}
