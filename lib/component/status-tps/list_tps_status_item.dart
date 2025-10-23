import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';

/**
 * 
 * Ketika presentase == 50% warna kuning
 * ketika presentase > 70 % warna oranye
 * ketika presentase > 80% warna merah
 * ketika presentase < 50 % warna hijau
 * 
 */

class ListStatusItem extends StatelessWidget {
  double presentaseBerat;
  double presentaseVolume;
  String nama_tps;
  String kapasitasVolume;
  String kapasitasBerat;
  String beratRealtime;
  String volumeRealtime;
  String id_tps;

  


  ListStatusItem({this.presentaseBerat, this.presentaseVolume, this.nama_tps, this.kapasitasBerat, this.kapasitasVolume, this.beratRealtime, this.volumeRealtime, this.id_tps});
  @override
  Widget build(BuildContext context) {
  // int berat = ;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Text(nama_tps),
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Berat : $beratRealtime/$kapasitasBerat'),
            LinearPercentIndicator(
              backgroundColor: Colors.grey[300],
              lineHeight: 8.0,
              width: MediaQuery.of(context).size.height * 0.2,
              percent: presentaseBerat,
              progressColor: presentaseBerat < .5
                  ? Colors.green
                  : (presentaseBerat > .49 && presentaseBerat < .7)
                      ? Colors.yellow
                      : (presentaseBerat >= .7 && presentaseBerat < .9)
                          ? Colors.orange
                          : (presentaseBerat > .8) ? Colors.red : Colors.transparent,
            ),
            Text('Volume :  $volumeRealtime/$kapasitasVolume'),
            LinearPercentIndicator(
              backgroundColor: Colors.grey[300],
              lineHeight: 8.0,
              width: MediaQuery.of(context).size.height * 0.2,
              percent: presentaseVolume,
              progressColor: presentaseVolume < .5
                  ? Colors.green
                  : (presentaseVolume > .49 && presentaseVolume < .7)
                      ? Colors.yellow
                      : (presentaseVolume >= .7 && presentaseVolume < .9)
                          ? Colors.orange
                          : (presentaseVolume > .8) ? Colors.red : Colors.transparent,
            ),
          ],
        ),
      ],
    );
  }
}
