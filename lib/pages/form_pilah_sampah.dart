import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/form-pilihan-sampah/bottom_pilihan_information.dart';
import 'package:neraca_limbah_pelindo/component/form-pilihan-sampah/form_sampah.dart';
import 'package:neraca_limbah_pelindo/component/form-pilihan-sampah/list_sampah.dart';
import 'package:neraca_limbah_pelindo/pages/kategori_page.dart';
import 'package:neraca_limbah_pelindo/provider/add_pilahan_provider.dart';
import 'package:neraca_limbah_pelindo/provider/pilahanProvider.dart';
import 'package:neraca_limbah_pelindo/pages/ringkasan_pilihan.dart';
import 'package:provider/provider.dart';

class FormPilahSampah extends StatefulWidget {
  String transaksi_id;
  String no_transaksi;

  FormPilahSampah({@required this.transaksi_id, this.no_transaksi});
  @override
  _FormPilahSampahState createState() => _FormPilahSampahState();
}

class _FormPilahSampahState extends State<FormPilahSampah> {

  BuildContext context;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  //  Provider.of<AddPilahanProvider>(context).clear; 
  }

  @override
  Widget build(context) {
    final pilahanProvider = Provider.of<PilahanProvider>(context);
    final addPilahanProvider = Provider.of<AddPilahanProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.no_transaksi,
          style: TextStyle(color: Colors.white),
        ),
        actions: <Widget>[
          IconButton(
              icon: Icon(Icons.delete),
              onPressed: () => addPilahanProvider.clear()),
          IconButton(
              icon: Icon(Icons.add),
              onPressed: (){
                addPilahanProvider.idTransaksi = widget.transaksi_id;
                addPilahanProvider.noTransaksi = widget.no_transaksi;
                Navigator.push(context, MaterialPageRoute(builder: (context)=>KategoriPage()));
              }),
        ],
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),

      floatingActionButton: addPilahanProvider.items.isNotEmpty ? FlatButton(
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (ctx)=>RingkasanPilahan(transaksi_id: widget.transaksi_id, no_transaksi :widget.no_transaksi)));
        },
              child: Container(
          padding: EdgeInsets.all(20),
          height: MediaQuery.of(context).size.height * 0.12,
          width: MediaQuery.of(context).size.width * 0.35,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Text('Lanjut', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),),
        ),
      ) : null,
      body: Column(
          children: <Widget>[
            Container(
            height: MediaQuery.of(context).size.height * 0.62,
              child: ListSampah(),
            ),
            // Padding(
            //   padding: const EdgeInsets.only(top:5.0),
            //   child: BottomPilihan(
            //     transaksi_id: widget.transaksi_id,
            //     no_transaksi: widget.no_transaksi,
            //   ),
            // )
          ],
        ),
    );
  }
}
