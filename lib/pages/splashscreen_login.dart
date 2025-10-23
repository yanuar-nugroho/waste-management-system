import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/provider/kirim-tps-provider.dart';
import 'package:neraca_limbah_pelindo/provider/pilahanProvider.dart';
import 'package:neraca_limbah_pelindo/provider/tps_provider.dart';
import 'package:splashscreen/splashscreen.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:provider/provider.dart';

class LoginSplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final initProvider =  Provider.of<InitProvider>(context);
    final tpsProvider = Provider.of<TPSProvider>(context);
    final kirimTpsProvider = Provider.of<KirimTPSProvider>(context);
    // kirimTpsProvider.fetchToTps();
    tpsProvider.fetchTPS();
    initProvider.getTheData();
    Provider.of<PilahanProvider>(context).fetchPilahan();

    return SplashScreen(
      seconds: 5,
      navigateAfterSeconds: '/main',
    );
  }
}