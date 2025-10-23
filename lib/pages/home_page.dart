import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/home-component/header_build.dart';
import 'package:neraca_limbah_pelindo/component/home-component/list_menu.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

SharedPreferences preferences;

  String nama, privilege;

  getPreference()async{
    print('executed');
    preferences = await SharedPreferences.getInstance();
    setState(() {
      nama = preferences.getString('nama');
    privilege = preferences.getString('privilege');
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    getPreference();
    super.initState();
    getPreference();
  }

  @override
  Widget build(BuildContext context) {
    final initProvider =  Provider.of<InitProvider>(context);
    // initProvider.getTheData();
    // // print(initProvider.lokasiItem[0]);
    print('home ${initProvider.jadwal.length}');
    return Scaffold(
      body: SingleChildScrollView(
              child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            HeaderBuild(nama: nama,),
            Padding(
              padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.05),
              child: MenuBuilder(),
            ),
          ],
        ),
      ),
    );
  }
}