import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/models/antrian_pilahan_model.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';

class ListJadwal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ListingPilahan>(
      future: Services().getApi('list-pilahan', null),
      builder: (context, data) {
        if (data.connectionState == ConnectionState.done) {
          if (data.data != null) {
            return Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: List.generate(
                    data.data.data.length, //get length of data
                    (i) {
                      print(i);
                      return Container(
                        child: Container(
                          // height: MediaQuery.of(context).size.height * 0.15,
                          decoration: BoxDecoration(
                            border: (i == 0) ? Border.all(
                              color: Theme.of(context).primaryColor
                            ) : null ,
                          color: i % 2 == 1 ? Colors.white : Colors.grey[100],
                          ),
                          padding:
                              EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                          child: ListTile(
                            title:  Text(data.data.data[i].id_lokasi),
                            trailing: Text(data.data.data[i].no_transaksi),
                            subtitle: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(data.data.data[i].waktu),
                                // SizedBox(
                                //   width: 20,
                                // ),
                                // Text('20:00'),
                                SizedBox(
                                  width: 20,
                                ),
                                Text('Pagi',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ))
                              ],
                            ),
                            // trailing: Icon(Icons.done),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          } else {
            return Center(
              child: Text('There is no data found'),
            );
          }
        } else {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }
}
