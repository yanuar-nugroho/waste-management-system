import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/assets/colors/custom_color.dart';
import 'package:neraca_limbah_pelindo/pages/detail_status_sampah_page_baru.dart';
import 'package:neraca_limbah_pelindo/pages/list_gedung.dart';
import 'package:neraca_limbah_pelindo/pages/list_kirim_tps_page.dart';
import 'package:neraca_limbah_pelindo/pages/main_splash_screen.dart';
import 'package:neraca_limbah_pelindo/pages/pilih_lokasi.dart';
import 'package:neraca_limbah_pelindo/pages/splashscreen_login.dart';
import 'package:neraca_limbah_pelindo/provider/add_pilahan_provider.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:neraca_limbah_pelindo/provider/kirim-tps-provider.dart';
import 'package:neraca_limbah_pelindo/provider/pilahanProvider.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:neraca_limbah_pelindo/pages/ambil_sampah_page.dart';
import 'package:neraca_limbah_pelindo/pages/detail_status_tps.dart';
import 'package:neraca_limbah_pelindo/pages/jadwal_ambil_sampah_page.dart';
import 'package:neraca_limbah_pelindo/pages/home_page.dart';
import 'package:neraca_limbah_pelindo/pages/kirim_tps_page.dart';
import 'package:neraca_limbah_pelindo/pages/konfirmasi_kirim.dart';
import 'package:neraca_limbah_pelindo/pages/login_page.dart';
import 'package:neraca_limbah_pelindo/pages/pilah_sampah_page.dart';
import 'package:neraca_limbah_pelindo/pages/profile_page.dart';
import 'package:neraca_limbah_pelindo/pages/status_tps_page.dart';
import 'package:neraca_limbah_pelindo/provider/userProvider.dart';

import 'package:provider/provider.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context)=>InitProvider(),),
        ChangeNotifierProvider(create: (context)=>TPSProvider(),),
        ChangeNotifierProvider(create: (context)=>KirimTPSProvider(),),
        ChangeNotifierProvider(create: (context)=>PilahanProvider(),),
        ChangeNotifierProvider(create: (context)=>UserProvider(),),
        ChangeNotifierProvider(create: (context)=>AddPilahanProvider(),),
      ],
      child: MaterialApp(
        title: 'Neraca Sampah Pelindo',
        debugShowMaterialGrid: false,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: MyColor().cutomColor,
          buttonColor: Colors.red,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        // home: LoginPage(),
        routes: <String, WidgetBuilder>{
          '/': (context)=>MainSplashScreen(),
          '/login': (context) => LoginPage(),
          '/main': (context) => HomePage(),
          '/ambil-sampah': (context) => AmbilSampah(),
          '/jadwal-ambil-sampah': (context) => JadwalAmbilSampah(),
          '/pilah-sampah': (context) => PilahSampah(),
          '/status-tps': (context) => StatusTPS(),
          '/detail-status-tps': (context) => DetailStatusTPS(),
          '/kirim-tps': (context) => KirimTps(),
          '/konfirmasi-tps': (context) => KonfirmasiKirim(),
          '/profile': (context) => Profile(),
          '/list-gedung': (context) => ListGedung(),
          '/splash-login': (context)=>LoginSplashScreen(),
          '/pilih-lokasi': (context)=>PilihLokasi(),
          '/list-kirim-tps': (context)=>ListKirimTPS(),
          '/detail': (context)=>DetailStatusPage(),
        },
      ),
    );
  }
}
