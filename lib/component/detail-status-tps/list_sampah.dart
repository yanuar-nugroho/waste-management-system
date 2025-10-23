import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/pengurangan-tps/list_sampah.dart';
import 'package:neraca_limbah_pelindo/models/to-tps.dart';
import 'package:neraca_limbah_pelindo/models/tps_model.dart';
import 'package:neraca_limbah_pelindo/pages/list_jenis_tps.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:provider/provider.dart';

class ListSampah extends StatelessWidget {
  String id_tps;
  ListSampah({this.id_tps});
  
  void getDataAndNavigate(BuildContext context,String tps_id, String jenis_id){
    Navigator.push(context, MaterialPageRoute(builder: (context)=>ListJenisTPS(id_tps: tps_id, id_jenis: jenis_id,)));
  }
  
  @override
  Widget build(BuildContext context) {
    final tpsProvider = Provider.of<TPSProvider>(context);
    return Expanded(
      child: SingleChildScrollView(
        child: Center(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: [
                DataColumn(label: Text('Nama Jenis')),
                DataColumn(label: Text('Berat')),
                DataColumn(label: Text('Volume')),
                // DataColumn(label: Text('ACT')),
              ],
              rows: List<DataRow>.generate(
                tpsProvider.transaksiTps.length,
                (i) {
                  return DataRow(
                    cells: [
                      DataCell(Text(tpsProvider.transaksiTps[i].nama_jenis.toString()), onTap: ()=>getDataAndNavigate(context, id_tps, tpsProvider.transaksiTps[i].id_jenis)),
                      DataCell(Text('${tpsProvider.transaksiTps[i].berat} KG'),onTap: ()=>getDataAndNavigate(context, id_tps, tpsProvider.transaksiTps[i].id_jenis)),
                      DataCell(Text('${tpsProvider.transaksiTps[i].volume} L'),onTap: ()=>getDataAndNavigate(context, id_tps, tpsProvider.transaksiTps[i].id_jenis)),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
