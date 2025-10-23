import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/models/lokasi_model.dart';
import 'package:neraca_limbah_pelindo/pages/pilih_jadwal_lokasi.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:provider/provider.dart';

class PilihLokasi extends StatefulWidget {
  @override
  PilihLokasiState createState() => PilihLokasiState();
}

class PilihLokasiState extends State<PilihLokasi> {
  static Color selectedBorderColor = Colors.white;
  List<Lokasi> lokasi = [];
  List<Map<String, dynamic>> location = [];
  String nextPageUrl;
  ScrollController _scrollController = ScrollController();
  bool isLoading = true;
  bool onLoad = false;
  String message;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Services().getApi('list-lokasi', null).then((val) {
      setState(() {
        message = val['api_message'];
      });
      print('val $val');
      if (val['api_status'] == 1) {
        setState(() {
          nextPageUrl = val['data']['next_page_url'];
        });
        for (var item in val['data']['data']) {
          setState(() {
            location.add(item);
          });
        }
        print(location[0]['nama_lokasi']);
      }
      setState(() {
        isLoading = false;
      });
    });
    _scrollController.addListener(() {
      print(_scrollController.position.pixels);
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (nextPageUrl != null) {
          setState(() {
            onLoad = true;
          });
          Services().getNextPage(nextPageUrl).then((val) {
            setState(() {
              nextPageUrl = val['data']['next_page_url'];
            });
            for (var item in val['data']['data']) {
              setState(() {
                location.add(item);
              });
            }
            setState(() {
              onLoad = false;
            });
          });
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
    final initProvider = Provider.of<InitProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Pilih Lokasi",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : location.isNotEmpty
              ? Stack(
                children: <Widget>[
                  ListView.separated(
                      controller: _scrollController,
                      itemBuilder: (context, i) {
                        return FlatButton(
                          padding: EdgeInsets.all(0),
                          onPressed: () {
                            initProvider.clearWaktu();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PilihJadwalLokasi(
                                  id_lokasi: location[i]['id_lokasi'],
                                  nama_lokasi: location[i]['nama_lokasi'],
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.only(left: 10),
                            height: MediaQuery.of(context).size.height * 0.08,
                            child: ListTile(
                              title: Text('${location[i]['nama_lokasi']}'),
                              subtitle: Text('${location[i]['kode_lokasi']}'),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, i) => Divider(),
                      itemCount: location.length),
                      onLoad ? Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(.5)
                        ),
                        child: Center(child: CircularProgressIndicator()),
                      ) : Container()
                ],
              )
              : Center(child: Text(message)),
    );
  }
}
