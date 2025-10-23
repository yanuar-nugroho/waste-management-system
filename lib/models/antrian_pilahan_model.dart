
class ListingPilahan{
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
  List<ListPilahan> data;

  ListingPilahan.fromJson(Map<String, dynamic> json){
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
    List<ListPilahan> temp = [];
    for (var i = 0; i < json['data']['data'].length; i++) {
      ListPilahan lp = ListPilahan(json['data']['data'][i]);
      temp.add(lp);
    }
    data = temp;
    } else {
      api_status = json['api_status'];
    api_message = json['api_message'];
    }
    // print(next_page_url);
  }
}

class ListPilahan{
  String rn;
  String id_transaksi;
  String id_jadwal;
  String id_lokasi;
  String status;
  String waktu;
  String berat;
  String volume;
  String created_by;
  String created_at;
  String updated_at;
  String no_transaksi;
  String nama_lokasi;
  String nama_tipe;

  ListPilahan(data){
    rn = data['rn'];
    id_transaksi = data['id_transaksi'];
    id_jadwal = data['id_jadwal'];
    id_lokasi = data['id_lokasi'];
    status = data['status'];
    waktu = data['waktu'];
    berat = data['berat'];
    volume = data['volume'];
    created_by = data['created_by'];
    created_at = data['created_at'];
    updated_at = data['updated_at'];
    no_transaksi = data['no_transaksi'];
    nama_lokasi = data['nama_lokasi'];
    nama_tipe = data['nama_tipe'];
  }
}