import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/detail-status-tps/list_sampah.dart';
import 'package:neraca_limbah_pelindo/models/tps_model.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'list_jenis_tps.dart';

class DetailStatusPage extends StatefulWidget {
  double presentaseBerat;
  double presentaseVolume;
  String maxBerat, maxVolume, realTimeVolume, realTimeBerat;
  String namaTps;
  String id_tps;

  DetailStatusPage(
      {this.id_tps,
      this.namaTps,
      this.presentaseBerat,
      this.presentaseVolume,
      this.realTimeBerat,
      this.realTimeVolume,
      this.maxBerat,
      this.maxVolume});
  @override
  _DetailStatusPageState createState() => _DetailStatusPageState();
}

class _DetailStatusPageState extends State<DetailStatusPage>
    with SingleTickerProviderStateMixin {
  TabController controller;
  ScrollController controller1 = ScrollController();
  ScrollController controller2 = ScrollController();
  List<JenisToTPS> data = [];
  String nextPageUrl;
  String nextpageUrlJenis;
  List limbah = [];
  List limbahByJenis = [];
  bool isLoadingLimbah = true;
  bool isLoadingJenis = true;

  @override
  void initState() {
    super.initState();
    print('init');
    print((widget.presentaseBerat * int.parse(widget.maxBerat)) * 100);
    print(widget.presentaseVolume * 100);
    Services().getApi('list-report-tps', 'id_tps=${widget.id_tps}').then((val) {
      // print(val);
      if (val['api_status'] == 1) {
        setState(() {
          nextPageUrl = val['data']['details']['next_page_url'];
        });
        for (var item in val['data']['status_details']) {
          setState(() {
            limbah.add(item);
          });
        }
      }
      for (var item in val['data']['details']['data']) {
        setState(() {
          limbahByJenis.add(item);
        });
      }
      setState(() {
        isLoadingLimbah = false;
        isLoadingJenis = false;
      });
    });
    // Services()
    //     .getApi('list-transaksi-tps', 'id_tps=${widget.id_tps}')
    //     .then((val) {
    //   if (val['api_status'] == 1) {
    //     for (var item in val['data']) {
    //       setState(() {
    //         limbahByJenis.add(item);
    //       });
    //     }
    //   }
    //   setState(() {
    //     isLoadingJenis = false;
    //   });
    // });
    controller = TabController(
      length: 2,
      vsync: this,
    );
    controller2.addListener(() {
      print(
          controller1.position.pixels == controller1.position.maxScrollExtent);
      if (controller1.position.pixels == controller1.position.maxScrollExtent &&
          nextPageUrl != null) {
        Services().getNextPage(nextPageUrl).then((val) {
          if (val['api_status'] == 1) {
            setState(() {
              nextPageUrl = val['data']['details']['next_page_url'];
            });
            for (var item in val['data']['details']['data']) {
              setState(() {
                limbahByJenis.add(item);
              });
            }
          }
        });
      }
    });
    // controller2.addListener(() {});
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller1.dispose();
    controller2.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tpsProvider = Provider.of<TPSProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.namaTps}',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),
      body: Column(
        children: <Widget>[
          Expanded(
              child: Container(
            // height: MediaQuery.of(context).size.height * 0.4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  'Berat : ${widget.realTimeBerat}/${widget.maxBerat}',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 10,
                ),
                buildPecentage(widget.presentaseBerat, context),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Volume : ${widget.realTimeVolume}/${widget.maxVolume}',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 10,
                ),
                buildPecentage(widget.presentaseVolume, context),
              ],
            ),
            // color: Colors.amber,
          )),
          Expanded(
              flex: 2,
              child: TabBarView(
                children: <Widget>[
                  isLoadingLimbah
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : SingleChildScrollView(
                          controller: controller1,
                          child: DataTable(
                              columns: [
                                DataColumn(label: Text('Jenis')),
                                DataColumn(label: Text('Kategori')),
                                DataColumn(
                                    label: Text(
                                  'Berat\nVolume',
                                  textAlign: TextAlign.center,
                                )),
                                // DataColumn(label: Text('Tanggal')),
                              ],
                              rows: List.generate(
                                  limbah.isEmpty ? 1 : limbah.length, (i) {
                                if (limbah.isNotEmpty) {
                                  return DataRow(cells: [
                                    DataCell(Text(limbah[i]['nama_jenis']),
                                        onTap: () {
                                      getDataAndNavigate(
                                          context,
                                          widget.id_tps,
                                          limbah[i]['id_jenis'],
                                          limbah[i]['id_kategori']);
                                    }),
                                    DataCell(Text(limbah[i]['nama_kategori']),
                                        onTap: () {
                                      getDataAndNavigate(
                                          context,
                                          widget.id_tps,
                                          limbah[i]['id_jenis'],
                                          limbah[i]['id_kategori']);
                                    }),
                                    DataCell(
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: <Widget>[
                                            Text('${limbah[i]['berat']} KG'),
                                            Text(
                                              '${limbah[i]['volume']} L',
                                            ),
                                          ],
                                        ), onTap: () {
                                      getDataAndNavigate(
                                          context,
                                          widget.id_tps,
                                          limbah[i]['id_jenis'],
                                          limbah[i]['id_kategori']);
                                    }),
                                  ]);
                                } else {
                                  return DataRow(cells: [
                                    DataCell(Text('')),
                                    DataCell(Text('')),
                                    DataCell(Text('')),
                                  ]);
                                }
                              })),
                        ),
                  isLoadingJenis
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : SingleChildScrollView(
                          controller: controller2,
                          child: DataTable(
                              columns: [
                                DataColumn(label: Text('Jenis')),
                                // DataColumn(label: Text('Kategori')),
                                // DataColumn(label: Text('IN')),
                                DataColumn(label: Text('Jumlah')),
                              ],
                              rows: List.generate(
                                  limbahByJenis.isEmpty
                                      ? 1
                                      : limbahByJenis.length, (i) {
                                if (limbahByJenis.isEmpty) {
                                  return DataRow(cells: [
                                    DataCell(Text('')),
                                    // DataCell(Text('')),
                                    // DataCell(Text('')),
                                    DataCell(Text('')),
                                  ]);
                                } else {
                                  return DataRow(cells: [
                                    DataCell(
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: <Widget>[
                                          Text(limbahByJenis[i]['nama_jenis']
                                              .toString()),
                                          Text(limbahByJenis[i]
                                              ['nama_kategori']),
                                        ],
                                      ),
                                    ),
                                    // DataCell(
                                    //   Column(
                                    //     crossAxisAlignment:
                                    //         CrossAxisAlignment.center,
                                    //     mainAxisAlignment:
                                    //         MainAxisAlignment.center,
                                    //     children: <Widget>[
                                    //       Text(
                                    //           '${limbahByJenis[i]['in_berat']} KG'),
                                    //       Text(
                                    //           '${limbahByJenis[i]['in_volume']} L'),
                                    //     ],
                                    //   ),
                                    // ),
                                    DataCell(
                                      Text('${limbahByJenis[i]['jumlah']}'),
                                    ),
                                  ]);
                                }
                              })),
                        ),
                ],
                controller: controller,
              )),
        ],
      ),
    );
  }

  void getDataAndNavigate(BuildContext context, String tps_id, String jenis_id,
      String kategori_id) {
    // print(jenis_id);
    // print(kategori_id);
    // print(jenis_id);

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ListJenisTPS(
                  id_tps: tps_id,
                  id_jenis: jenis_id,
                  id_kategori: kategori_id,
                )));
  }

  Widget buildPecentage(double percentage, BuildContext context) {
    return LinearPercentIndicator(
      backgroundColor: Colors.grey[300],
      alignment: MainAxisAlignment.center,
      lineHeight: 18.0,
      width: MediaQuery.of(context).size.height * 0.4,
      percent: percentage,
      progressColor: percentage < .5
          ? Colors.green
          : (percentage > .49 && percentage < .7)
              ? Colors.yellow
              : (percentage >= .7 && percentage < .9)
                  ? Colors.orange
                  : (percentage > .8)
                      ? Colors.red
                      : (percentage == null)
                          ? Colors.transparent
                          : Colors.transparent,
    );
  }
}
