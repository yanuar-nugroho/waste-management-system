import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:provider/provider.dart';

class HeaderPengurangan extends StatefulWidget {
  String nama_tps;
  HeaderPengurangan({this.nama_tps});
  @override
  _HeaderPenguranganState createState() => _HeaderPenguranganState();
}

class _HeaderPenguranganState extends State<HeaderPengurangan> {
    String value;
    String nama_jenis = 'nama jenis';
    String id_jenis;

    final _formKey = GlobalKey<FormState>();

    bool beratAutofocus = false;
    bool volumeAutofocus = false;

  @override
  Widget build(BuildContext context) {
    final initProvider = Provider.of<InitProvider>(context);
    final tpsprvider = Provider.of<TPSProvider>(context);


    TextEditingController beratController = TextEditingController();
    TextEditingController volumeController = TextEditingController();

    void setValue(String val){
      setState(() {
        value = val;
      });
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.27,
      child: Column(
        children: <Widget>[
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              '${widget.nama_tps}',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Text('Isikan jumlah berat dan volume yang akan di kurangi'),
          Container(
            margin:
                EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.02),
            padding: EdgeInsets.all(10),
            child: Form(
              key: _formKey,
                          child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  Container(
                    width: MediaQuery.of(context).size.width * 0.38,
                    height: MediaQuery.of(context).size.height * 0.047,
                    padding: EdgeInsets.all(10),
                    alignment: Alignment.center,
                    child: DropdownButton(
                      value: value,
                      items: List.generate(
                        tpsprvider.transaksiTps.length,
                        (i) => DropdownMenuItem(
                          child: Text(tpsprvider.transaksiTps[i].nama_jenis),
                          value: tpsprvider.transaksiTps[i].nama_jenis,
                        ),
                      ),
                      onChanged: (val){
                        setState(() {
                          nama_jenis = val;
                        });
                        for (var i = 0; i < tpsprvider.transaksiTps.length; i++) {
                          if (val == tpsprvider.transaksiTps[i].nama_jenis) {
                          setState(() {
                            id_jenis = tpsprvider.transaksiTps[i].id_jenis;
                          });
                        }
                        }
                      },
                      underline: Container(),
                      hint: Text(nama_jenis, maxLines: 2,),
                    ),
                    decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(25)),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.25,
                    height: MediaQuery.of(context).size.height * 0.05,
                    child: TextFormField(
                      autofocus: beratAutofocus,
                      validator: (val){
                        if (val.isEmpty) {
                          return 'Kosong';
                        }
                      },
                      keyboardType: TextInputType.number,
                      controller: beratController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25)),
                        labelText: 'Berat',
                      ),
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.25,
                    height: MediaQuery.of(context).size.height * 0.05,
                    child: TextFormField(
                      autofocus: volumeAutofocus,
                      validator: (val){
                        if (val.isEmpty) {
                          return 'Kosong';
                        }
                      },
                      keyboardType: TextInputType.number,
                      controller: volumeController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25)),
                        labelText: 'Volume',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          FlatButton(
            onPressed: () {
              if (_formKey.currentState.validate() && nama_jenis != 'nama jenis') {
                print(id_jenis);
                print(nama_jenis);
                print(volumeController.text);
                print(beratController.text);

                tpsprvider.addKurangiTps({
                  "id_jenis": id_jenis,
                  "nama_jenis": nama_jenis,
                  "volume": volumeController.text,
                  "berat": beratController.text,
                });
                setState(() {
                  nama_jenis = 'nama jenis';
                });
              }else{
                showDialog(context: context, child: AlertDialog(
                  title: Text('Form Kosong'),
                  content: Text('Silahkan isi form terlebih dahulu'),
                ));
              }
            },
            child: Container(
              width: MediaQuery.of(context).size.width * 0.25,
              height: MediaQuery.of(context).size.height * 0.05,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(25)),
              child: Text(
                'Tambah',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
              ),
            ),
          )
        ],
      ),
    );
  }
}
