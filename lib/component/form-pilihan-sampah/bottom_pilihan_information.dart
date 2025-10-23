import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/pages/ringkasan_pilihan.dart';
import 'package:neraca_limbah_pelindo/provider/add_pilahan_provider.dart';
import 'package:neraca_limbah_pelindo/provider/pilahanProvider.dart';
import 'package:provider/provider.dart';

class BottomPilihan extends StatelessWidget {
  String transaksi_id;
  String no_transaksi;

  BottomPilihan({this.transaksi_id, @required this.no_transaksi});
  @override
  Widget build(BuildContext context) {
    final pilahanProvider = Provider.of<PilahanProvider>(context);
    final addPilahanProvider = Provider.of<AddPilahanProvider>(context);
    return Container(
      height: MediaQuery.of(context).size.height * 0.25,
      decoration: BoxDecoration(
      color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            offset: Offset(0, -3),
            blurRadius: 6
          )
        ]
      ),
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
                    buildText('Total Berat Pilihan'),
                    buildText('\ ${addPilahanProvider.getTotalBerat()} KG'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    buildText('Total Volume Pilihan'),
                    buildText('\t${addPilahanProvider.getTotalVolume()} L'),
                  ],
                ),
              ],
            ),
          ),
          FlatButton(onPressed: (){
            if (addPilahanProvider.pilahanItem.isNotEmpty) {
              Navigator.push(context, MaterialPageRoute(builder: (ctx)=>RingkasanPilahan(transaksi_id: transaksi_id, no_transaksi :no_transaksi)));
            } else {
              showDialog(context: context,child: AlertDialog(
                content: Container(
                  height: MediaQuery.of(context).size.height * 0.1,
                  alignment: Alignment.center,
                  child: Text('Silahakan pilah sampah terlebih dahulu'),
                ),
                actions: <Widget>[
                  FlatButton(onPressed: ()=>Navigator.pop(context), child: Text('Ok'))
                ],
              ));
            }
          }, child: Container(
            child: Container(
              height: MediaQuery.of(context).size.height * 0.08,
              width: MediaQuery.of(context).size.width * 0.65,
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.09),
              decoration: BoxDecoration(
                border: Border.all(color: Theme.of(context).primaryColor, width: 3),
                borderRadius: BorderRadius.circular(50),
                color: Colors.white
              ),
              child: Text('Simpan', style: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontSize: 22,
                    fontWeight: FontWeight.bold
                  )),
            )
          ))
        ],
      ),
    );
  }

  Widget buildText(String content){
    return Container(
      padding: EdgeInsets.all(5),
      child: Text(content, style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),),
    );
  }
}