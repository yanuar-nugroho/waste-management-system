class DataTPS {
  int api_status;
  String api_message;
  int current_page;
  String first_page_url;
  int from;
  int last_page;
  String last_page_url;
  String next_page_url;
  String path;
  int per_page;
  String prev_page_url;
  int to;
  int total;
  List<TPS> data;

  DataTPS.fromJson(Map<String, dynamic> json) {
    if (json['api_status'] == 1) {
      api_status = json['api_status'];
    api_message = json['api_message'];
    current_page = json['data']['current_page'];
    first_page_url = json['data']['first_page_url'];
    from = json['data']['from'];
    last_page = json['data']['last_page'];
    last_page_url = json['data']['last_page_url'];
    next_page_url = json['data']['next_page_url'];
    path = json['data']['path'];
    per_page = json['data']['per_page'];
    prev_page_url = json['data']['prev_page_url'];
    to = json['data']['to'];
    total = json['data']['total'];

    List<TPS> temp = [];
    for (var i = 0; i < json['data']['data'].length; i++) {
      print(json['data']['data'].length);
      TPS tps = TPS(json['data']['data'][i]);
      temp.add(tps);
    }
    data = temp;
    } else {
      api_status = json['api_status'];
    api_message = json['api_message'];
    data = [];
    }
    // print(data.length);
  }
}

class TPS {
  String rn;
  String id_tps;
  String nama_tps;
  String kapasitas_berat;
  String kapasista_volume;
  String berat_realtime;
  String volume_realtime;
  String sisa_berat;
  String sisa_volume;

  TPS(data) {
    rn = data['rn'];
    id_tps = data['id_tps'];
    nama_tps = data['nama_tps'];
    kapasitas_berat = data['kapasitas_berat'];
    kapasista_volume = data['kapasitas_volume'];
    berat_realtime = data['berat_realtime'];
    volume_realtime = data['volume_realtime'];
    sisa_berat = data['sisa_berat'];
    sisa_volume = data['sisa_volume'];
  }
}

class TransaksiToTPSModel {
  int api_status;
  String api_message;
  String next_page_url;
  List<TransaksiToTPSItem> data;

  TransaksiToTPSModel.fromJson(Map<String, dynamic> json) {
    api_status = json['api_status'];
    api_message = json['api_message'];
    data = [];
    if (api_status == 1) {
      next_page_url = json['next_page_url'];
      List<TransaksiToTPSItem> temp = [];
    for (var i = 0; i < json['data'].length; i++) {
      TransaksiToTPSItem toTPSItem = TransaksiToTPSItem(json['data'][i]);
      temp.add(toTPSItem);
    }
    data = temp;
    }
  }
}

class TransaksiToTPSItem {
  String id_jenis, nama_jenis, berat, volume, no_pilahan;

  TransaksiToTPSItem(data) {
    id_jenis = data['id_jenis'];
    nama_jenis = data['nama_jenis'];
    berat = data['berat'];
    volume = data['volume'];
    no_pilahan = data['no_pilahan'];
  }
}

class ListJenisToTPS {
  int api_status;
  String api_message;
  int current_page;
  String first_page_url;
  int from;
  int last_page;
  String last_page_url;
  String next_page_url;
  String path;
  int per_page;
  String prev_page_url;
  int to;
  int total;
  List<JenisToTPS> data;

  ListJenisToTPS.fromJson(Map<String, dynamic> json) {
    api_status = json['api_status'];
    api_message = json['api_message'];
    current_page = json['data']['current_page'];
    first_page_url = json['data']['first_page_url'];
    from = json['data']['from'];
    last_page = json['data']['last_page'];
    last_page_url = json['data']['last_page_url'];
    next_page_url = json['data']['next_page_url'];
    path = json['data']['path'];
    per_page = json['data']['per_page'];
    prev_page_url = json['data']['prev_page_url'];
    to = json['data']['to'];
    total = json['data']['total'];

    List<JenisToTPS> temp = [];
    for (var i = 0; i < json['data']['data'].length; i++) {
      print(json['data']['data'].length);
      JenisToTPS jenisToTPS = JenisToTPS(json['data']['data'][i]);
      temp.add(jenisToTPS);
    }
    data = temp;
    print(data.length);
  }
}

class JenisToTPS {
  String rn;
  String id_transaksi_tps;
  String id_tps;
  String id_sub_transaksi;
  String in_berat;
  String in_volume;
  String out_berat;
  String out_volume;
  String waktu;
  String created_at;
  String id_jenis;
  String nama_jenis;

  JenisToTPS(data) {
    rn = data['rn'];
    id_transaksi_tps = data['id_transaksi_tps'];
    id_tps = data['id_tps'];
    id_sub_transaksi = data['id_sub_transaksi'];
    in_berat = data['in_berat'];
    in_volume = data['in_volume'];
    out_berat = data['out_berat'];
    out_volume = data['out_volume'];
    waktu = data['waktu'];
    created_at = data['created_at'];
    id_jenis = data['id_jenis'];
    nama_jenis = data['nama_jenis'];
  }
}
