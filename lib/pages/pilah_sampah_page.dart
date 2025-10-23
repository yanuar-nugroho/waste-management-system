import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/jadwal-ambil-sampah/list_jadwal.dart';
import 'package:neraca_limbah_pelindo/component/pilah_sampah/item_list_pilah_sampah.dart';
import 'package:neraca_limbah_pelindo/pages/form_pilah_sampah.dart';
import 'package:neraca_limbah_pelindo/provider/add_pilahan_provider.dart';
import 'package:neraca_limbah_pelindo/provider/pilahanProvider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:neraca_limbah_pelindo/models/antrian_pilahan_model.dart';
import 'package:provider/provider.dart';

class PilahSampah extends StatefulWidget {
  @override
  _PilahSampahState createState() => _PilahSampahState();
}

class _PilahSampahState extends State<PilahSampah> {
  List<ListPilahan> pilahan = [];
  List pilah = [];
  ScrollController _scrollController = ScrollController();
  String nextPageUrl;
  bool isLoading = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Services().getApi('list-pilahan', null).then((val) {
      print(val);
      if (val['api_status'] == 1) {
        setState(() {
          nextPageUrl = val['data']['next_page_url'];
        });
        for (var item in val['data']['data']) {
          setState(() {
            pilah.add(item);
          });
        }
      }
      print(pilahan.length);
      setState(() {
        isLoading = false;
      });
    });
    // Services().getPilahan().then((val) {
    //   // print('executed');
    //   print('${val.api_status}');
    //   if (val.api_status == 1) {
    //     setState(() {
    //     nextPageUrl = val.next_page_url;
    //   });
    //   print(nextPageUrl);
    //   for (var item in val.data) {
    //     setState(() {
    //       pilahan.add(item);
    //       print(item);
    //     });
    //   }
    //   }
    //   setState(() {
    //     isLoading = false;
    //   });
    // });
    _scrollController.addListener(() {
      // print(_scrollController.position.pixels);
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (nextPageUrl != null) {
          Services().getNextPage(nextPageUrl).then((val) {
            setState(() {
              nextPageUrl = val['data']['next_page_url'];
            });
            for (var item in val['data']['data']) {
              setState(() {
                pilah.add(item);
              });
            }
          });
          // Services().getPageNextPilahan(nextPageUrl).then((val){
          //   setState(() {
          //       nextPageUrl = val.next_page_url;
          //     });
          //   for (var item in val.data) {
          //     setState(() {
          //       pilahan.add(item);
          //     });
          //   }
          // });
          print(pilahan.length);
        }
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pilahanProvider = Provider.of<PilahanProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "List Pilah Sampah",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),
      body: isLoading
          ? Container(
              alignment: Alignment.center,
              child: CircularProgressIndicator(),
            )
          : pilah.isNotEmpty
              ? ListView.separated(
                  controller: _scrollController,
                  itemBuilder: (context, i) {
                    return FlatButton(
                      onPressed: () {
                        Provider.of<AddPilahanProvider>(context, listen: false).clear();
                        pilahanProvider.clearItemPost();
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => FormPilahSampah(
                                    transaksi_id: pilah[i]['id_transaksi'],
                                    no_transaksi: pilah[i]['no_transaksi'])));
                      },
                      child: ItemListPilahan(
                        namaLokasi: pilah[i]['nama_lokasi'],
                        namaTipe: pilah[i]['nama_tipe'],
                        noPilahan: pilah[i]['no_transaksi'],
                        waktu: pilah[i]['waktu'],
                      ),
                    );
                  },
                  separatorBuilder: (context, i) => Divider(),
                  itemCount: pilah.length)
              : Center(child: Text('Not Found')),
    );
  }
}
