import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/pages/pengurangan_tps.dart';

class PenguranganButton extends StatelessWidget {

  String nama_tps, id_tps;
  PenguranganButton({this.nama_tps, this.id_tps});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.15,
      width: double.infinity,
      child: Center(
        child: FlatButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (ctx)=>PenguranganTPS(nama_tps : nama_tps, id_tps: id_tps)));
        }, child: Container(
          height: MediaQuery.of(context).size.height * 0.09,
          width: MediaQuery.of(context).size.width * 0.6,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Theme.of(context).buttonColor,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Text('Pengurangan TPS', style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold
          ),),
        )),
      ),
    );
  }
}
