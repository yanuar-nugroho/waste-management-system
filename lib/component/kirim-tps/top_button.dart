import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/provider/kirim-tps-provider.dart';
import 'package:neraca_limbah_pelindo/provider/pilahanProvider.dart';
import 'package:provider/provider.dart';

class BuildTopButton extends StatefulWidget {
  @override
  BuildTopButtonState createState() => BuildTopButtonState();
}

class BuildTopButtonState extends State<BuildTopButton> {

  Icon icons = Icon(Icons.check_box_outline_blank, color: Colors.black,);

  @override
  Widget build(BuildContext context) {
    final kirimtpsprovider = Provider.of<KirimTPSProvider>(context);
    final pilahanProvide = Provider.of<PilahanProvider>(context);
    return Container(
      padding: EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Container(
            child: Row(
              children: <Widget>[
                IconButton(icon: icons, color: Colors.black,onPressed: (){
                  if (kirimtpsprovider.items.length <= 0) {
                    kirimtpsprovider.removeAll();
                    for (var i = 0; i < kirimtpsprovider.totpsitems.length; i++) {
                      kirimtpsprovider.addItem(kirimtpsprovider.totpsitems[i].id_sub_transaksi);
                    }
                    setState(() {
                      icons = Icon(Icons.check_box);
                    });
                    print(kirimtpsprovider.items.length);
                  } else {
                    kirimtpsprovider.removeAll();
                    setState(() {
                      icons = Icon(Icons.check_box_outline_blank, color: Colors.black,);
                    });
                  }
                }),
                Text('Pilih Semuanya')
              ],
            ),
          ),
          // Container(
          //   height: 50,
          //   width: 50,
          //   decoration: BoxDecoration(
          //     color: Theme.of(context).primaryColor,
          //     borderRadius: BorderRadius.circular(50)
          //   ),
          //   child: Icon(
          //     Icons.filter_list,
          //   ),
          // ),
        ],
      ),
    );
  }
}
