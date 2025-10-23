import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Services {
  //  static const String _baseUrl = 'http://sampah.tgemas.pelindo.co.id/dev/neraca/public/';
 static const String _baseUrl = 'http://sampah.tgemas.pelindo.co.id/';
 static const String baseUrl = 'http://sampah.tgemas.pelindo.co.id/api/transaksi';
//  static const String baseUrl = 'http://sampah.tgemas.pelindo.co.id/dev/neraca/public/api/transaksi';
  SharedPreferences preferences;
  var res, jsonData;
  Map<String, dynamic> response;
  List data = List();
  var uri;
  String token;

  Future postLogin(String username, String password) async {
    String url = '${_baseUrl}api/auth/login';
    print(url);
    try {
      res = await http.post(
        url,
        body: {
          'username': username,
          'password': password,
        },
      ).timeout(Duration(seconds: 10));
      response = json.decode(res.body);
      if (res.statusCode == 200) {
        if (response['api_status'] == 1) {
          preferences = await SharedPreferences.getInstance();
          preferences.setString('token', response["access_token"]);
          preferences.setString('nama', response['data']["nama"]);
          preferences.setString(
              'email_address', response['data']["email_address"]);
          preferences.setString(
              'privilege', response['data']["nama_privilege"]);
          preferences.setString(
              'privilege_id', response['data']["id_privilege"]);
          return response;
        } else {
          // print(response['api_status']);
          return response;
        }
        // preferences.setString('token', response["access_token"]);
      } else {
        // throw Exception('Something Wrong');
        response = {
          'api_status': 0,
          'api_message': 'Network Error',
        };
        return response;
      }
    } catch (e) {
      print(e);
      response = {
        'api_status': 0,
        'api_message': '$e',
      };
      return response;
    }
  }

  Future postApi(String url, Map<String, dynamic> body) async {
    preferences = await SharedPreferences.getInstance();
    token = preferences.getString('token');
    body['token'] = token;
    print('${baseUrl}/$url');
    print(body);
    try {
      res = await http
          .post('${baseUrl}/$url', body: body).timeout(Duration(milliseconds: 10000));
          print(' body : ${res.body}');
      if (res.statusCode == 200) {
        jsonData = json.decode(res.body);
        return jsonData;
      } else {
        print(res.body);
        jsonData = {
          'api_status': 0,
          'api_message': 'Network Error',
        };
        return jsonData;
      }
    } catch (e) {
      print(e);
      jsonData = {
        'api_status': 0,
        'api_message': '$e',
      };
      return jsonData;
    }
  }

  Future getApi(String url, String parameters) async {
    preferences = await SharedPreferences.getInstance();
    token = preferences.getString('token');
    print('${baseUrl}/$url?token=${token}&$parameters');
    try {
      if (parameters == null) {
        res = await http
            .get('${baseUrl}/$url?token=$token').timeout(Duration(seconds:10));
      } else {
        res = await http
            .get('${baseUrl}/$url?token=${token}&$parameters').timeout(Duration(seconds:10));
      }
      if (res.statusCode == 200) {
        jsonData = json.decode(res.body);
        return jsonData;
      } else {
        print(res.body);
        jsonData = {
          'api_status': 0,
          'api_message': 'Network Error',
        };
        return jsonData;
      }
    } catch (e) {
      jsonData = {
        'api_status': 0,
        'api_message': '$e',
      };
      return jsonData;
    }
  }

  Future getNextPage(String url) async {
    preferences = await SharedPreferences.getInstance();
    token = preferences.getString('token');
    print('${url}?token=$token');
    try {
      res = await http.get('${url}&token=$token').timeout(Duration(seconds: 10));
      if (res.statusCode == 200) {
        jsonData = json.decode(res.body);
        return jsonData;
      } else {
        print(res.body);
        jsonData = {
          'api_status': 0,
          'api_message': 'Network Error',
        };
        return jsonData;
      }
    } catch (e) {
      jsonData = {
          'api_status': 0,
          'api_message': '$e',
        };
        return jsonData;
    }

  }
}
