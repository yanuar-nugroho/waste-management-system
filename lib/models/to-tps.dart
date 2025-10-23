class ToTpSModelData {
  String api_message;
  int api_status;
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
  List<ToTPSModel> data;

  ToTpSModelData.fromJson(Map<String, dynamic> json) {
    print(json);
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

      List<ToTPSModel> temp = [];
      for (var i = 0; i < json['data']['data'].length; i++) {
        ToTPSModel tpsModel = ToTPSModel(json['data']['data'][i]);
        temp.add(tpsModel);
      }
      data = temp;
    } else {
      api_status = json['api_status'];
      api_message = json['api_message'];
    }
  }
}

class ToTPSModel {
  String id_sub_transaksi;
  String nama_lokasi;
  String nama_jenis;
  String no_pilahan;
  String berat;
  String volume;

  ToTPSModel(json) {
    id_sub_transaksi = json['id_sub_transaksi'];
    nama_lokasi = json['nama_lokasi'];
    nama_jenis = json['nama_jenis'];
    no_pilahan = json['no_pilahan'];
    berat = json['berat'];
    volume = json['volume'];
  }
}

class ToTpSModelDataByNo {
  String api_message;
  int api_status;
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
  List<ToTPSModel> data;

  ToTpSModelDataByNo.fromJson(Map<String, dynamic> json) {
    print(json);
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

    List<ToTPSModel> temp = [];
    for (var i = 0; i < json['data']['data'].length; i++) {
      ToTPSModel tpsModel = ToTPSModel(json['data']['data'][i]);
      temp.add(tpsModel);
    }
    data = temp;
    print(next_page_url);
  }
}

class ToTPSModelByNo {
  String id_sub_transaksi;
  String nama_lokasi;
  String nama_jenis;
  String no_pilahan;
  String berat;
  String volume;

  ToTPSModelByNo(json) {
    id_sub_transaksi = json['id_sub_transaksi'];
    nama_lokasi = json['nama_lokasi'];
    nama_jenis = json['nama_jenis'];
    no_pilahan = json['no_pilahan'];
    berat = json['berat'];
    volume = json['volume'];
  }
}
