import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/home-component/list_menu_item.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MenuBuilder extends StatefulWidget {
  @override
  _MenuBuilderState createState() => _MenuBuilderState();
}

class _MenuBuilderState extends State<MenuBuilder> {
  SharedPreferences pref;
  String privilege_id;

  List<Map> menu = [
    {
      'imgUrl': 'lib/assets/images/menu/trash.png',
      'title': 'Ambil Sampah',
      'routePath': '/pilih-lokasi'
    },
    {
      'imgUrl': 'lib/assets/images/menu/select.png',
      'title': 'Pilah Sampah',
      'routePath': '/pilah-sampah'
    },
    {
      'imgUrl': 'lib/assets/images/menu/go.png',
      'title': 'Kirim Ke TPS',
      'routePath': '/list-kirim-tps'
    },
    {
      'imgUrl': 'lib/assets/images/menu/status.png',
      'title': 'Status TPS',
      'routePath': '/status-tps'
    },
  ];

  void getPrivilege() async {
    pref = await SharedPreferences.getInstance();
    setState(() {
      privilege_id = pref.getString('privilege_id');
    });
    print(privilege_id == '25');
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getPrivilege();
  }

  @override
  Widget build(BuildContext context) {
    if (privilege_id == '21') {
      return Column(
        children: <Widget>[
          MenuItem(
            imgUrl: menu[0]['imgUrl'],
            title: menu[0]['title'],
            routePath: menu[0]['routePath'],
          )
        ],
      );
    } else if (privilege_id == '25') {
      return Column(
        children: <Widget>[
          MenuItem(
            imgUrl: menu[1]['imgUrl'],
            title: menu[1]['title'],
            routePath: menu[1]['routePath'],
          )
        ],
      );
    } else if (privilege_id == '26') {
      return Column(
        children: <Widget>[
          MenuItem(
            imgUrl: menu[2]['imgUrl'],
            title: menu[2]['title'],
            routePath: menu[2]['routePath'],
          )
        ],
      );
    } else if (privilege_id == '27') {
      return Column(
        children: <Widget>[
          MenuItem(
            imgUrl: menu[3]['imgUrl'],
            title: menu[3]['title'],
            routePath: menu[3]['routePath'],
          )
        ],
      );
    } else {
      return Column(
        children: <Widget>[
          MenuItem(
            imgUrl: menu[0]['imgUrl'],
            title: menu[0]['title'],
            routePath: menu[0]['routePath'],
          ),
          MenuItem(
            imgUrl: menu[1]['imgUrl'],
            title: menu[1]['title'],
            routePath: menu[1]['routePath'],
          ),
          MenuItem(
            imgUrl: menu[2]['imgUrl'],
            title: menu[2]['title'],
            routePath: menu[2]['routePath'],
          ),
          MenuItem(
            imgUrl: menu[3]['imgUrl'],
            title: menu[3]['title'],
            routePath: menu[3]['routePath'],
          )
        ],
      );
    }
  }
}
