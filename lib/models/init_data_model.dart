
class DataModel{
  List<Lokasi> lokasi;
  List<Jadwal> jadwal;
  List<Jenis> jenis;
  List<TPS> tps;
  List<Satuan> satuan;
  

  DataModel.fromJson(Map<String, dynamic> data){
    List <Lokasi>tmp = [];
    for (var i = 0; i < data['lokasi'].length; i++) {
      Lokasi lks = Lokasi(data['lokasi'][i]);
      tmp.add(lks);
    }
    lokasi = tmp;
    List <Jadwal> jadwalTemp = [];
    for (var i = 0; i < data['jadwal'].length; i++) {
      Jadwal lks = Jadwal(data['jadwal'][i]);
      print(i);
      print(data['jadwal'][i]);
      jadwalTemp.add(lks);
    }
    jadwal = jadwalTemp;
    print(jadwal.length);

    List<Jenis> jenisTemp = [];
    for (var i = 0; i < data['jenis'].length; i++) {
      Jenis jns = Jenis(data['jenis'][i]);
      jenisTemp.add(jns);
    }
    jenis = jenisTemp;

    List<TPS> tpsTemp = [];
    for (var i = 0; i < data['tps'].length; i++) {
      TPS lks = TPS(data['tps'][i]);
      tpsTemp.add(lks);
    }
    tps = tpsTemp;

    List<Satuan> satuanTemp = [];
    for (var i = 0; i < data['satuan'].length; i++) {
      Satuan lks = Satuan(data['satuan'][i]);
      satuanTemp.add(lks);
    }
    satuan = satuanTemp;
  }
}


class Lokasi{
  String id_lokasi;
  String nama_lokasi;
  String kode_lokasi;

  Lokasi(data){
    id_lokasi = data['id_lokasi'];
    nama_lokasi = data['nama_lokasi'];
    kode_lokasi = data['kode_lokasi'];
  }

}

class Jadwal {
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

class Jenis {
  String id_jenis;
  String nama_jenis;
  String kode_jenis;  

  Jenis(data){
    id_jenis = data['id_jenis'];
    nama_jenis = data['nama_jenis'];
    kode_jenis = data['kode_jenis'];
    
  }
}

class TPS {
  String id_tps;
  String nama_tps;
  String kapasitas_berat;
  String kapasista_volume;

  TPS(data){
    id_tps = data['id_tps'];
    nama_tps = data['nama_tps'];
    kapasitas_berat = data['kapasitas_berat'];
    kapasista_volume = data['kapasista_volume'];
  }

}

class Satuan{
  int id_satuan;
  String nama_satuan;
  String deskripsi;

  Satuan(data){
    id_satuan = data['id_satuan'];
    nama_satuan = data['nama_satuan'];
    deskripsi = data['deskripsi'];
  }
}