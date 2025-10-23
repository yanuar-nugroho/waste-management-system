import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/pages/ringkasan_pengurangan_sampah.dart';
import 'package:neraca_limbah_pelindo/provider/postingProvider.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:provider/provider.dart';

class BottomPengrangan extends StatefulWidget {

  String id_tps;
  BottomPengrangan({this.id_tps});

  @override
  _BottomPengranganState createState() => _BottomPengranganState();
}

class _BottomPengranganState extends State<BottomPengrangan> {
  
  String waktu = 'Waktu';
    String tanggal;
    String jam;
  
  @override
  Widget build(BuildContext context) {
    // final pilahanProvider = Provider.of<PilahanProvider>(context);
    final tpsprovider = Provider.of<TPSProvider>(context);

    return Container(
      height: MediaQuery.of(context).size.height * 0.33,
      padding: EdgeInsets.all(20),
      width: double.infinity,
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
                    buildText('\ ${tpsprovider.getBerat()} KG'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    buildText('Total Volume'),
                    buildText('\t ${tpsprovider.getVolume()} L'),
                  ],
                ),
              ],
            ),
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
                    if (val.month < 10 && val.day < 10) {
                      setState(() {
                        tanggal = '${val.year}-0${val.month}-0${val.day}';
                      });
                    } else if (val.month < 10) {
                      tanggal = '${val.year}-0${val.month}-${val.day}';
                    } else if (val.day < 10) {
                      tanggal = '${val.year}-${val.month}-0${val.day}';
                    } else {
                      tanggal = '${val.year}-${val.month}-${val.day}';
                    }
                    showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    ).then((val) {
                      if (val != null) {
                        if (val.hour < 10 && val.minute < 10) {
                          setState(() {
                            jam = '0${val.hour}:0${val.minute}:00';
                          });
                        } else if (val.minute < 10) {
                          setState(() {
                            jam = '${val.hour}:0${val.minute}:00';
                          });
                        } else if (val.hour < 10) {
                          setState(() {
                            jam = '0${val.hour}:${val.minute}:00';
                          });
                        } else {
                          setState(() {
                            jam = '${val.hour}:${val.minute}:00';
                          });
                        }
                          setState(() {
                            waktu = '${tanggal} ${jam}';
                          });
                          print(waktu);
                      }
                    });
                  }
                });
                print(waktu);
              },
              child: Container(
                height: MediaQuery.of(context).size.height * 0.05,
                width: double.infinity,
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                    // color: Theme.of(context).primaryColor,
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(8)),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      '$waktu',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                    Icon(
                      Icons.date_range,
                    )
                  ],
                ),
              )),
          FlatButton(
              onPressed: () {
                if (waktu == null || waktu == 'Waktu' || waktu == '') {
                  showDialog(context: context, child: AlertDialog(title: Text('Woops'),content: Text('Waktu Kosong, harap pilih waktu'),actions: <Widget>[FlatButton(onPressed: ()=>Navigator.pop(context), child: Text('Ok'))],));
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (ctx) => RingkasanPengurangan(
                          waktu: waktu,
                          id_tps: widget.id_tps,
                        )));
                }
              },
              child: Container(
                  child: Container(
                height: MediaQuery.of(context).size.height * 0.08,
                width: MediaQuery.of(context).size.width * 0.6,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.09),
                decoration: BoxDecoration(
                    border: Border.all(
                        color: Theme.of(context).primaryColor, width: 3),
                    borderRadius: BorderRadius.circular(50),
                    color: Colors.white),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text('Selanjutnya',
                        style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontSize: 22,
                            fontWeight: FontWeight.bold)),
                    Icon(
                      Icons.arrow_forward,
                      color: Theme.of(context).primaryColor,
                      size: 24,
                    )
                  ],
                ),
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
