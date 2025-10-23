class LokasiModel {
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
  List<Lokasi> data;

  LokasiModel.fromJson(Map<String, dynamic> json) {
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

    List<Lokasi> temp = [];
    for (var item in json['data']['data']) {
      Lokasi lks = Lokasi(item);
      temp.add(lks);
    }
    data = temp;
    } else {
      api_status = json['api_status'];
    api_message = json['api_message'];
    }
  }
}

class Lokasi {
  String id_lokasi;
  String nama_lokasi;
  String kode_lokasi;

  Lokasi(data) {
    id_lokasi = data['id_lokasi'];
    nama_lokasi = data['nama_lokasi'];
    kode_lokasi = data['kode_lokasi'];
  }
}
