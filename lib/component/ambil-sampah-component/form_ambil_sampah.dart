import 'package:flutter/material.dart';

class FormpAmbilSampah extends StatelessWidget {
  List<String> items = [
    'Items',
    'Items',
    'Items',
    'Items',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      height: MediaQuery.of(context).size.height * 0.85,
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                buildDivider(context),
                buildTitle('Lokasi'),
                buildDropdownButton(context, items),
                buildDivider(context),
                buildTitle('Jadwal'),
                buildDropdownButton(context, items),
                buildDivider(context),
                buildTitle('Waktu'),
                buildDatePickerDate(context),
              ],
            ),
          ),
          FlatButton(onPressed: () {}, child: Container(
            height: MediaQuery.of(context).size.height * 0.08,
            width: MediaQuery.of(context).size.height * 0.35,
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadius.circular(50)
            ),
            alignment: Alignment.center,
            child: Text('Tambah', style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold
            )),
          ))
        ],
      ),
    );
  }

  Widget buildDivider(BuildContext context) => Container(
        decoration: BoxDecoration(border: Border.all(width: 2)),
        width: MediaQuery.of(context).size.width * 0.15,
      );

  Widget buildTitle(String title) => Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Text(
          title,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      );

  Widget buildDropdownButton(BuildContext context, List<String> title) {
    return Container(
      padding: EdgeInsets.all(3),
      margin: EdgeInsets.only(bottom: 20),
      child: DropdownButton(
        underline: Container(),
        hint: Container(
          width: MediaQuery.of(context).size.width * 0.82,
          child: Text('Pilih Lokasi'),
        ),
        items: List.generate(
            items.length,
            (i) => DropdownMenuItem(
                  child: Text(items[i]),
                  value: items[i],
                )),
        onChanged: (value) => print(value),
      ),
      decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(),
          borderRadius: BorderRadius.circular(5)),
    );
  }

  Widget buildDatePickerDate(BuildContext context) {
    return FlatButton(
      padding: EdgeInsets.all(0),
      onPressed: () {},
      child: Container(
        height: MediaQuery.of(context).size.height * 0.07,
        decoration: BoxDecoration(
            border: Border.all(), borderRadius: BorderRadius.circular(5)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                'Pilih Waktu',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black38,
                ),
              ),
              Icon(Icons.date_range)
            ],
          ),
        ),
      ),
    );
  }
}
