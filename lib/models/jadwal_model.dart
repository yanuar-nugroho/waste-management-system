class JadwalModel{
  int api_status;
  String api_message;
  List<Jadwal> data;

  JadwalModel.fromJson(Map<String, dynamic> json){
    if (json['api_status'] == 1) {
      api_status = json['api_status'];
    api_message = json['api_message'];
    List<Jadwal> temp = [];
    for (var item in json['data']) {
      Jadwal jadwal = Jadwal(item);
      data.add(jadwal);
    }
    data = temp;
    } else {
      api_status = json['api_status'];
    api_message = json['api_message'];
    }
  } 

}

class Jadwal{
String id_jadwal;
String id_lokasi;
String nama_tipe;
String waktu;

Jadwal(data){
  id_jadwal = data['id_jadwal'];
  id_lokasi = data['id_lokasi'];
  nama_tipe = data['nama_tipe'];
  waktu = data['waktu'];
}

}