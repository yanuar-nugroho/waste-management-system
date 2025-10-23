import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/models/tps_model.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';

class ListJenisTPS extends StatefulWidget {
  String id_tps, id_jenis, id_kategori;

  ListJenisTPS({this.id_jenis, this.id_tps, this.id_kategori});

  @override
  _ListJenisTPSState createState() => _ListJenisTPSState();
}

class _ListJenisTPSState extends State<ListJenisTPS> {
  List jenisToTps = [];
  String nextPageUrl;
  bool isLoading = true;
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Services()
        .getApi('list-report-tps',
            'id_tps=${widget.id_tps}&id_jenis=${widget.id_jenis}&id_kategori=${widget.id_kategori}')
        .then((val) {
          print(val);
      setState(() {
        nextPageUrl = val['data']['details']['next_page_url'];
      });
      for (var item in val['data']['details']['data']) {
        setState(() {
          jenisToTps.add(item);
        });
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
          Services().getNextPage(nextPageUrl).then((val) {
            setState(() {
              nextPageUrl = val['data']['next_page_url'];
            });
            for (var item in val['data']['data']) {
              setState(() {
                jenisToTps.add(item);
              });
            }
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
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'List Jenis Sampah',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          iconTheme: Theme.of(context).iconTheme,
        ),
        body: isLoading
            ? Container(
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ):jenisToTps.length > 0 ? ListView(
                controller: _scrollController,
                children: <Widget>[
                  DataTable(
                      columnSpacing: 60,
                      dataRowHeight: MediaQuery.of(context).size.height * 0.1,
                      columns: [
                        DataColumn(
                            label: Text(
                          'Kategori',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        )),
                        DataColumn(
                            label: Text(
                          'Jumlah',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        )),
                      ],
                      rows: List<DataRow>.generate(jenisToTps.length, (i) {
                        return DataRow(cells: [
                          DataCell(Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                jenisToTps[i]['nama_kategori'],
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                            '${jenisToTps[i]['nama_jenis']}',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          )
                            ],
                          )),
                          DataCell(Text('${jenisToTps[i]['jumlah']}'),),
                        ]);
                      })),
                ],
              ) : Container());
  }
}
