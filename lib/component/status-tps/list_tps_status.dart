import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/status-tps/list_tps_status_item.dart';
import 'package:neraca_limbah_pelindo/models/tps_model.dart';
import 'package:neraca_limbah_pelindo/pages/detail_status_sampah_page_baru.dart';
import 'package:neraca_limbah_pelindo/pages/detail_status_tps.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';

class ListStatusTPS extends StatefulWidget {
  @override
  _ListStatusTPSState createState() => _ListStatusTPSState();
}

class _ListStatusTPSState extends State<ListStatusTPS> {
  ProgressDialog pr;

  List<TPS> tps = [];
  List listTps = [];
  String nextPageUrl;
  bool isLoading = true;

  ScrollController _controller = ScrollController();

  double getPercentage(int max, int used) {
    double item = ((used / max) * 100) / 100;
    return item;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Services().getApi('list-tps', null).then((val) {
      print(val);
      if (val['api_status'] == 1) {
        setState(() {
          nextPageUrl = val['next_page_url'];
        });
        for (var item in val['data']['data']) {
          print(item['volume_realtime']);
          setState(() {
            listTps.add(item);
          });
//          print(item['berat_realtime']);
        }
      }
      setState(() {
        isLoading = false;
      });
    });
    _controller.addListener(() {
      if (_controller.position.pixels == _controller.position.maxScrollExtent &&
          nextPageUrl != null) {
        Services().getNextPage(nextPageUrl).then((val) {
          if (val['api_status'] == 1) {
            setState(() {
              nextPageUrl = val['next_page_url'];
            });
            for (var item in val['data']['data']) {
              setState(() {
                listTps.add(item);
              });
            }
          }
        });
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tpsProvider = Provider.of<TPSProvider>(context);
    pr = ProgressDialog(context, type: ProgressDialogType.Normal);
    pr.style(
        message: 'Tunggu sebentar ...',
        progressWidget: CircularProgressIndicator(),
        progressTextStyle: TextStyle(
          color: Theme.of(context).primaryColor,
        ));
    if (!isLoading) {
      if (listTps.isNotEmpty) {
        return ListView(
          children: List.generate(listTps.length, (i) {
//            print('ini : ${int.parse(listTps[i]['berat_realtime'])}');
            return FlatButton(
              padding: EdgeInsets.all(0),
              onPressed: () async {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (ctx) => DetailStatusPage(
                      namaTps: listTps[i]['nama_tps'],
                      realTimeBerat :listTps[i]['berat_realtime'],
                      realTimeVolume : listTps[i]['volume_realtime'], 
                      presentaseBerat: getPercentage(
                          int.parse(listTps[i]['kapasitas_berat']),
                          10),
                      presentaseVolume: getPercentage(
                          int.parse(listTps[i]['kapasitas_volume']),
                          int.parse(listTps[i]['volume_realtime'])),
                      id_tps: listTps[i]['id_tps'],
                      maxBerat: listTps[i]['kapasitas_berat'],
                      maxVolume: listTps[i]['kapasitas_volume'],
                    ),
                  ),
                );
              },
              child: Container(
                padding: EdgeInsets.all(16),
                color: (i % 2) == 0 ? Colors.white : Colors.grey[100],
                child: ListStatusItem(
                  presentaseBerat: getPercentage(
                      int.parse(listTps[i]['kapasitas_berat']),
                      10),
                  presentaseVolume: getPercentage(
                      int.parse(listTps[i]['kapasitas_volume']),
                      int.parse(listTps[i]['volume_realtime'])),
                  nama_tps: listTps[i]['nama_tps'],
                  id_tps: listTps[i]['id_tps'],
                  kapasitasBerat: listTps[i]['kapasitas_berat'],
                  kapasitasVolume: listTps[i]['kapasitas_volume'],
                  beratRealtime: listTps[i]['berat_realtime'],
                  volumeRealtime: listTps[i]['volume_realtime'],
                ),
              ),
            );
          }),
        );
      } else {
        return Container(
          child: Center(
            child: Text('Not Found'),
          ),
        );
      }
    } else {
      return Container(
        child: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
  }
}
