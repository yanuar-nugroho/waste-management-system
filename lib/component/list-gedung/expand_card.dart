import 'package:flutter/material.dart';
import 'package:expandable_card/expandable_card.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:provider/provider.dart';

class ExpandCard{
  ExpandableCard buildCard(BuildContext context, double height, String value, ){
    final initProvider = Provider.of<InitProvider>(context);
    return ExpandableCard(minHeight: height,maxHeight: height, backgroundColor: Colors.white, children: <Widget>[
          Container(
            height: MediaQuery.of(context).size.height * 0.45,
            width: double.infinity,
            alignment: Alignment.center,
            // color: Colors.red,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Container(
                  padding: EdgeInsets.all(10),
                  child: Text('Pilih Jadwal'),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: DropdownButton(
                      underline: Container(),
                      hint: Container(
                        width: MediaQuery.of(context).size.width * 0.74,
                        child: Text(value),
                      ),
                      items: List.generate(
                        initProvider.jadwal.length,
                        (i) => DropdownMenuItem(
                          child: Text('${initProvider.jadwal[i].nama_tipe}'),
                          value: '${initProvider.jadwal[i].nama_tipe}',
                        ),
                      ),
                      onChanged: (val) {
                        // setState(() {
                        //   value = val;
                        // });
                      }),
                ),
                Container(
                  child: Text('Waktu'),
                  padding: EdgeInsets.all(10),
                ),
                FlatButton(
                  padding: EdgeInsets.all(0),
                  onPressed: () {
                    showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2050))
                        .then((val) {
                      if (val != null) {
                        // print()
                        showTimePicker(
                            context: context, initialTime: TimeOfDay.now());
                      }
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.02),
                    width: MediaQuery.of(context).size.width * 0.845,
                    height: MediaQuery.of(context).size.height * 0.062,
                    padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.width * 0.03),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text('Pilih'),
                        Icon(
                          Icons.date_range,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Center(
                    child: FlatButton(
                      padding: EdgeInsets.all(0),
                      onPressed: () {
                        Navigator.pushNamed(context, '/konfirmasi-tps');
                      },
                      child: Container(
                        height: MediaQuery.of(context).size.height * 0.08,
                        width: MediaQuery.of(context).size.width * 0.5,
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Tambah',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ]);
  }
}