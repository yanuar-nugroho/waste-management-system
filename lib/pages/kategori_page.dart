import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/pages/pilih_jenis_pilahan.dart';
import 'package:provider/provider.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:neraca_limbah_pelindo/provider/add_pilahan_provider.dart';

class KategoriPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final initProvider = Provider.of<InitProvider>(context);
    final addPilahanProvider = Provider.of<AddPilahanProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Kategori",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),
      body: ListView.separated(
        separatorBuilder: (context, i) => Divider(),
        itemBuilder: (context, i) {
          return FlatButton(
            onPressed: () {
              addPilahanProvider.idKategori = initProvider.kategori[i]['id_kategori'];
              addPilahanProvider.namaKategori = initProvider.kategori[i]['nama_kategori']; 
              Navigator.push(context, MaterialPageRoute(builder: (context)=>PilihJenisPilahan()));
            },
            child: ListTile(
              title: Text(initProvider.kategori[i]['nama_kategori']),
            ),
          );
        },
        itemCount: initProvider.kategori.length,
      ),
    );
  }
}
