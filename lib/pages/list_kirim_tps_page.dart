import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/models/antrian_pilahan_model.dart';
import 'package:neraca_limbah_pelindo/models/tps_model.dart';
import 'package:neraca_limbah_pelindo/models/to-tps.dart';
import 'package:neraca_limbah_pelindo/pages/list_tps_kirim_tps_page.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';

class ListKirimTPS extends StatefulWidget {
  @override
  _ListKirimTPSState createState() => _ListKirimTPSState();
}

class _ListKirimTPSState extends State<ListKirimTPS> {
  List<ToTPSModel> selected = [];
  List<ToTPSModel> listTps = [];
  String nextPageurl;
  ScrollController _scrollController = ScrollController();
  ToTpSModelData data;
  bool isLoading = true;
  List toTps = [];
  List send2Tps = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Services().getApi('list-to-tps', null).then((val) {
      if (val['api_status'] == 1) {
        setState(() {
          nextPageurl = val['data']['next_page_url'];
        });
        for (var item in val['data']['data']) {
          setState(() {
            toTps.add(item);
          });
        }
      }
      setState(() {
        isLoading = false;
      });
    });
    // Services().fetchToTps().then((val) {
    //   if (val.api_status == 1) {
    //     setState(() {
    //     nextPageurl = val.next_page_url;
    //   });
    //   print(nextPageurl);
    //   for (var item in val.data) {
    //     setState(() {
    //       listTps.add(item);
    //     });
    //   }
    //   }
    //   setState(() {
    //     isLoading = false;
    //   });
    //   print(listTps.length);
    // });

    _scrollController.addListener(() {
      // print(_scrollController.position.pixels);
      // print('Scroll Controller');
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (nextPageurl != null) {
          Services().getNextPage(nextPageurl).then((val) {
            setState(() {
              nextPageurl = val['data']['next_page_url'];
            });
            for (var item in val['data']['data']) {
              setState(() {
                toTps.add(item);
              });
            }
          });
          // Services().getPageNextToTPS(nextPageurl).then((val) {
          //   setState(() {
          //     nextPageurl = val.next_page_url;
          //   });
          //   for (var item in val.data) {
          //     setState(() {
          //       listTps.add(item);
          //     });
          //   }
          // print(listTps.length);
          // });
        }
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Kirim TPS",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),
      floatingActionButton: send2Tps.isNotEmpty
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ListTPSPage(
                      datas: send2Tps,
                    ),
                  ),
                );
              },
              child: Icon(
                Icons.navigate_next,
                color: Colors.white,
              ),
              backgroundColor: Theme.of(context).primaryColor,
            )
          : null,
      body: isLoading
          ? Container(
              color: Colors.grey[300],
              child: Center(child: CircularProgressIndicator()),
            )
          : toTps.isNotEmpty
              ? ListView.builder(
                  controller: _scrollController,
                  itemBuilder: (context, i) {
                    return FlatButton(
                      onPressed: () {
                        if (send2Tps.contains(toTps[i])) {
                          setState(() {
                            send2Tps.remove(toTps[i]);
                          });
                        } else {
                          setState(() {
                            send2Tps.add(toTps[i]);
                          });
                        }
                      },
                      child: ListTile(
                        leading: send2Tps.contains(toTps[i])
                            ? Icon(
                                Icons.check_box,
                                color: Theme.of(context).primaryColor,
                              )
                            : Icon(Icons.check_box_outline_blank),
                        title: Text(toTps[i]['no_pilahan']),
                        subtitle: Text(toTps[i]['nama_lokasi']),
                        trailing: Text(toTps[i]['nama_jenis']),
                      ),
                    );
                  },
                  itemCount: toTps.length,
                )
              : Center(
                  child: Text('Belum ada sampah yang di pilah'),
                ),
    );
  }
}
