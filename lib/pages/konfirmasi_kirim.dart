import 'package:flutter/material.dart';

class KonfirmasiKirim extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Konfirmasi',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: Theme.of(context).iconTheme,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Center(
            child: Container(
              height: MediaQuery.of(context).size.height * 0.6,
              width: MediaQuery.of(context).size.width * 0.8,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey[500],
                      offset: Offset(0, 0),
                      blurRadius: 8,
                    )
                  ]),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    buildTitle(context, 'Total Sampah'),
                    buildContent(43, 60),
                    buildTitle(context, 'Status TPS Gajah Mungkur'),
                    buildContent(50, 80),
                    buildTitle(context, 'Waktu'),
                    Container(
                      padding: EdgeInsets.all(10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text('15-02-20'),
                          Text('15:00'),
                        ],
                      ),
                    ),
                    Divider(
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(30.0),
            child: FlatButton(
                onPressed: () {},
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.09,
                  width: MediaQuery.of(context).size.width * 0.6,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(50)),
                  child: Text(
                    'Kirim',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                  ),
                )),
          )
        ],
      ),
    );
  }

  Widget buildTitle(BuildContext context, String title) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }

  Widget buildContent(int berat, int volume) {
    return Column(
      children: <Widget>[
        ListTile(
          title: Text("Berat"),
          trailing: Text(':\t\t$berat Kg'),
        ),
        ListTile(
          title: Text("Volume"),
          trailing: Text(':\t\t$berat KG'),
        ),
        Divider(
          color: Colors.black,
        ),
      ],
    );
  }
}
