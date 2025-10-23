import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/provider/add_pilahan_provider.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:provider/provider.dart';

class PilihJenisPilahan extends StatelessWidget {
  String namaKategori, idKategori;

  PilihJenisPilahan({this.namaKategori, this.idKategori});

  TextEditingController beratController = TextEditingController();
  TextEditingController volumeController = TextEditingController();

  String jenis;
  String idJenis;
  String idSatuan;

  @override
  Widget build(BuildContext context) {
    final initProvider = Provider.of<InitProvider>(context);
    final addPilahanProvider = Provider.of<AddPilahanProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Jenis',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),
      body: ListView.separated(
          itemBuilder: (context, i) {
            return FlatButton(
              onPressed: () {
                showBottomSheet(
                    context: context,
                    builder: (context) {
                      final addPilahanProvider =
                          Provider.of<AddPilahanProvider>(context);
                      return Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.grey[300],
                                    offset: Offset(0, -3),
                                    blurRadius: 8)
                              ]),
                          height: MediaQuery.of(context).size.height * 0.3,
                          padding: EdgeInsets.symmetric(
                              horizontal:
                                  MediaQuery.of(context).size.width * 0.1),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Flexible(
                                    flex: 4,
                                    child: Container(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 10),
                                      child: TextFormField(
                                        controller: beratController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          labelText: 'Jumlah',
                                          // suffixText: 'KG',
                                        ),
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    flex: 2,
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          top: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.04),
                                      child: DropdownButton(
                                          items: List.generate(
                                              initProvider.satuan.length, (i) {
                                            print('ini jumlah : ' +
                                                initProvider.satuan[i]
                                                    ['nama_satuan']);
                                            return DropdownMenuItem(
                                              child: Text(initProvider.satuan[i]
                                                  ['nama_satuan']),
                                              value: initProvider.satuan[i]
                                                  ['nama_satuan'],
                                            );
                                          }),
                                          onChanged: (val) {
                                            print(val);
                                            for (var i = 0;
                                                i < initProvider.satuan.length;
                                                i++) {
                                              if (val ==
                                                  initProvider.satuan[i]
                                                      ['nama_satuan']) {
                                                addPilahanProvider.setJenis(
                                                    val,
                                                    initProvider.satuan[i]
                                                        ['id_satuan']);
                                              }
                                              // print('ini super: '+addPilahanProvider.jenis + ' ' + addPilahanProvider.satuanId);
                                            }
                                          },
                                          value: addPilahanProvider.jenis),
                                    ),
                                  ),
                                ],
                              ),
                              FlatButton(
                                  onPressed: () {
                                    if (beratController.text == '') {
                                      showDialog(
                                          context: context,
                                          child: AlertDialog(
                                            content: Container(
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.1,
                                              alignment: Alignment.center,
                                              child: Text(
                                                  'Jumlah atau Satuan Kosong'),
                                            ),
                                            actions: <Widget>[
                                              FlatButton(
                                                  onPressed: () =>
                                                      Navigator.pop(context),
                                                  child: Text('Ok'))
                                            ],
                                          ));
                                    } else if (double.parse(
                                            beratController.text) <=
                                        0) {
                                      showDialog(
                                          context: context,
                                          child: AlertDialog(
                                            content: Container(
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.1,
                                              alignment: Alignment.center,
                                              child: Text(
                                                  'Jumlah Harus Lebih dari 0'),
                                            ),
                                            actions: <Widget>[
                                              FlatButton(
                                                  onPressed: () =>
                                                      Navigator.pop(context),
                                                  child: Text('Ok'))
                                            ],
                                          ));
                                    } else {
                                      addPilahanProvider.addItem(
                                          kategori:
                                              addPilahanProvider.namaKategori,
                                          kategoriId:
                                              addPilahanProvider.idKategori,
                                          jenis: initProvider.jenis[i]
                                              ['nama_jenis'],
                                          jenisId: initProvider.jenis[i]
                                              ['id_jenis'],
                                          jumlah:
                                              double.parse(beratController.text),
                                          satuan: addPilahanProvider.jenis,
                                          satuanId:
                                              addPilahanProvider.satuanId);
                                      print(
                                          'list pilahan ${addPilahanProvider.pilahanItem.values.toList().length}');
                                      Navigator.pop(context);
                                      Navigator.pop(context);
                                      Navigator.pop(context);
                                    }
                                  },
                                  child: Container(
                                    height: MediaQuery.of(context).size.height *
                                        0.06,
                                    width:
                                        MediaQuery.of(context).size.width * 0.6,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(50),
                                        color: Theme.of(context).primaryColor),
                                    child: Text(
                                      'Simpan',
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ))
                            ],
                          ));
                    });
              },
              child: ListTile(
                title: Text(initProvider.jenis[i]['nama_jenis']),
              ),
            );
          },
          separatorBuilder: (context, i) {
            return Divider();
          },
          itemCount: initProvider.jenis.length),
    );
  }
}
