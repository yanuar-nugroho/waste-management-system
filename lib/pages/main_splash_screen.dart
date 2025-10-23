import 'package:flutter/material.dart';
import 'package:splashscreen/splashscreen.dart';

class MainSplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SplashScreen(
      seconds: 5,
      navigateAfterSeconds: '/login',
      photoSize: 120,
      image: Image.asset('lib/assets/images/Logo sementara.png',),

    );
  }
}