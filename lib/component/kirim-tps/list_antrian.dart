import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/provider/kirim-tps-provider.dart';
import 'package:neraca_limbah_pelindo/provider/pilahanProvider.dart';
import 'package:provider/provider.dart';

class ListAntrian extends StatefulWidget {
  @override
  _ListAntrianState createState() => _ListAntrianState();
}

class _ListAntrianState extends State<ListAntrian> {
  List<Map> data = [
    {
      'alamat': 'Jl. Pandanaran No 1',
      'isChecked': false,
    },
    {
      'alamat': 'Jl. Pandanaran No 2',
      'isChecked': false,
    },
    {
      'alamat': 'Jl. Pandanaran No 3',
      'isChecked': false,
    },
    {
      'alamat': 'Jl. Pandanaran No 4',
      'isChecked': false,
    },
    {
      'alamat': 'Jl. Pandanaran No 1',
      'isChecked': false,
    },
    {
      'alamat': 'Jl. Pandanaran No 2',
      'isChecked': false,
    },
    {
      'alamat': 'Jl. Pandanaran No 3',
      'isChecked': false,
    },
    {
      'alamat': 'Jl. Pandanaran No 4',
      'isChecked': false,
    },
    {
      'alamat': 'Jl. Pandanaran No 1',
      'isChecked': false,
    },
    {
      'alamat': 'Jl. Pandanaran No 2',
      'isChecked': false,
    },
    {
      'alamat': 'Jl. Pandanaran No 3',
      'isChecked': false,
    },
    {
      'alamat': 'Jl. Pandanaran No 4',
      'isChecked': false,
    },
  ];

  String value = 'Pilih';

  List<String> selected = [];

  void onSelected(String x) {
    selected.contains(x)
        ? setState(() {
            selected.add(x);
          })
        : print('items was added');
  }

  void onNotSelected(String x) {
    setState(() {
      selected.remove(x);
    });
  }

  void onSelectedAll() {
    for (var i = 0; i < data.length; i++) {
      setState(() {
        data[i]['isAllChecked'] = true;
        print(data[i]['isAllChecked']);
        selected.add(data[i]['alamat']);
      });
    }
  }

  void onNotSelectedAll() {
    for (var i = 0; i < data.length; i++) {
      setState(() {
        // data[i]['isAllChecked'] = false;
        selected.remove(data[i]['alamat']);
      });
    }
  }

  bool isinList(String x) {
    for (var i = 0; i < selected.length; i++) {
      if (selected[i] == x) {
        return true;
      } else {
        return false;
      }
    }
  }

  bool colorSelected = false;

  @override
  Widget build(BuildContext context) {
    final kirimtpsprovider = Provider.of<KirimTPSProvider>(context);

    final pilahanProvider = Provider.of<PilahanProvider>(context);
        print('iini to tps data ${kirimtpsprovider.totpsitems.length}');
    return Expanded(
        child: ListView(
      children: List.generate(kirimtpsprovider.totpsitems.length, (i) {
        return Container(
          child: FlatButton(
            onPressed: () {
              if (kirimtpsprovider.items.contains(kirimtpsprovider.totpsitems[i].id_sub_transaksi)) {
                setState(() {
                  kirimtpsprovider.romoveItem(kirimtpsprovider.totpsitems[i].id_sub_transaksi);
                });
              }else{
                setState(() {
                  kirimtpsprovider.addItem(kirimtpsprovider.totpsitems[i].id_sub_transaksi);
                });
              }
              // print(kirimtpsprovider.items.contains('Items ${i}'));
            },
            child: Container(
              child: ListTile(
                leading: kirimtpsprovider.items.contains(kirimtpsprovider.totpsitems[i].id_sub_transaksi)
                    ? Icon(Icons.check_box)
                    : Icon(Icons.check_box_outline_blank),
                title: Row(
                  children: <Widget>[
                    Text(kirimtpsprovider.totpsitems[i].no_pilahan),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.1,),
                    Text(kirimtpsprovider.totpsitems[i].nama_jenis)
                  ],
                ),
                subtitle: Text(kirimtpsprovider.totpsitems[i].nama_lokasi),                
                trailing: Column(
                  children: <Widget>[
                    Text('${kirimtpsprovider.totpsitems[i].berat} KG'),
                    Text('${kirimtpsprovider.totpsitems[i].volume} L')
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    ));
  }
}
