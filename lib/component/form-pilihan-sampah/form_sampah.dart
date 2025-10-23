import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/models/init_data_model.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:neraca_limbah_pelindo/provider/pilahanProvider.dart';
import 'package:provider/provider.dart';

class FormPilihan extends StatefulWidget {
  String transaksi_id;

  FormPilihan({this.transaksi_id});
  @override
  _FormPilihanState createState() => _FormPilihanState();
}

class _FormPilihanState extends State<FormPilihan> {

  TextEditingController beratController = TextEditingController();
  TextEditingController volumeController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final pilahanProvider = Provider.of<PilahanProvider>(context);
    final initProvider = Provider.of<InitProvider>(context);
    return Container();
    // return Container(
    //   height: MediaQuery.of(context).size.height * 0.24,
    //   padding: EdgeInsets.all(0),
    //   decoration: BoxDecoration(color: Colors.white, boxShadow: [
    //     BoxShadow(color: Colors.grey[300], offset: Offset(0, 3), blurRadius: 6)
    //   ]),
    //   child: Column(
    //       mainAxisAlignment: MainAxisAlignment.start,
    //       children: <Widget>[
    //         Container(
    //           margin:
    //               EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.03),
    //           padding: EdgeInsets.all(10),
    //           child: Form(
    //             key: _formKey,
    //                           child: Row(
    //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    //               children: <Widget>[
    //                 Container(
    //                   width: MediaQuery.of(context).size.width * 0.35,
    //                   height: MediaQuery.of(context).size.height * 0.07,
    //                   padding: EdgeInsets.all(10),
    //                   child: DropdownButton(
    //                     items: List.generate(
    //                       initProvider.jenis.length,
    //                       (i) => DropdownMenuItem(
    //                         child: Text(initProvider.jenisItem[i].nama_jenis),
    //                         value: initProvider.jenisItem[i].nama_jenis,
    //                       ),
    //                     ),
    //                     onChanged: (val) {
    //                       print(val);
    //                       setState(() {
    //                         value = val;
    //                       });
    //                       for (var i = 0; i < initProvider.jenisItem.length; i++) {
    //                         print('executed');
    //                         if (val == initProvider.jenisItem[i].nama_jenis) {
    //                           setState(() {
    //                             jenis_id = initProvider.jenisItem[i].id_jenis;
    //                           });
    //                           print(jenis_id);
    //                           break;
    //                         }
    //                       }
    //                     },
    //                     underline: Container(),
    //                     hint: Container(
    //                       alignment: Alignment.center,
    //                       width: 59,
    //                       child: Text(value),
    //                     ),
    //                   ),
    //                   decoration: BoxDecoration(
    //                       border: Border.all(),
    //                       borderRadius: BorderRadius.circular(25)),
    //                 ),
    //                 Container(
    //                   width: MediaQuery.of(context).size.width * 0.25,
    //                   height: MediaQuery.of(context).size.height * 0.07,
    //                   child: TextFormField(
    //                     autofocus: false,
    //                     keyboardType: TextInputType.number,
    //                     validator: (val){
    //                       if (val.isEmpty) {
    //                         return 'Kosong';
    //                       } 
    //                         return null;
    //                     },
    //                     controller: beratController,
    //                     decoration: InputDecoration(
    //                       border: OutlineInputBorder(
    //                           borderRadius: BorderRadius.circular(25)),
    //                       hintText: 'Berat',
    //                     ),
    //                   ),
    //                 ),
    //                 Container(
    //                   width: MediaQuery.of(context).size.width * 0.25,
    //                   height: MediaQuery.of(context).size.height * 0.07,
    //                   // alignment: Alignment.center,
    //                   child: TextFormField(
    //                     autofocus: false,
    //                     keyboardType: TextInputType.number,
    //                     controller: volumeController,
    //                     validator: (val){
    //                       if (val.isEmpty) {
    //                         return 'Kosong';
    //                       } 
    //                         return null;
    //                     },
    //                     decoration: InputDecoration(
    //                       border: OutlineInputBorder(
    //                           borderRadius: BorderRadius.circular(25)),
    //                       hintText: 'Volume',
    //                     ),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ),
    //         FlatButton(
    //           onPressed: () {
    //             if (_formKey.currentState.validate() && value != 'jenis') {
    //             print('validate : ${_formKey.currentState.validate()}');
    //             pilahanProvider.additemPost(widget.transaksi_id, jenis_id, int.parse(beratController.text), int.parse(volumeController.text), value);
    //             print(pilahanProvider.items.length);
    //             beratController.clear();
    //             volumeController.clear();
    //             setState(() {
    //               value = 'jenis';
    //             });

    //             }
    //           },
    //           child: Container(
    //             width: MediaQuery.of(context).size.width * 0.25,
    //             height: MediaQuery.of(context).size.height * 0.05,
    //             alignment: Alignment.center,
    //             decoration: BoxDecoration(
    //                 color: Theme.of(context).primaryColor,
    //                 borderRadius: BorderRadius.circular(25)),
    //             child: Text(
    //               'Tambah',
    //               style:
    //                   TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
    //             ),
    //           ),
    //         )
    //       ],
    //     ),
    // );
  }
}
