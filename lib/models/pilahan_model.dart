class PilahanModel{
  String id_transaksi;
  String id_lokasi;
  String id_jadwal;
  String status;
  String berat;
  String volume;
  String no_transaksi;
  String nama_lokasi;
  String nama_tipe;


  PilahanModel.fromJson(Map<String, dynamic> json){
    id_transaksi = json['id_transaksi'];
    id_lokasi = json['id_lokasi'];
    id_jadwal = json['id_jadwal'];
    status = json['status'];
    berat = json['berat'];
    volume = json['volume'];
    no_transaksi = json['no_transaksi'];
    nama_lokasi = json['nama_lokasi'];
    nama_tipe = json['nama_tipe'];
  }
}