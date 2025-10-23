import 'package:flutter/material.dart';

class MyColor {
  static const Map<int, Color> color = {
    50: Color.fromRGBO(64, 174, 161, .1),
    100: Color.fromRGBO(64, 174, 161, .2),
    200: Color.fromRGBO(64, 174, 161, .3),
    300: Color.fromRGBO(64, 174, 161, .4),
    400: Color.fromRGBO(64, 174, 161, .5),
    500: Color.fromRGBO(64, 174, 161, .6),
    600: Color.fromRGBO(64, 174, 161, .7),
    700: Color.fromRGBO(64, 174, 161, .8),
    800: Color.fromRGBO(64, 174, 161, .9),
    900: Color.fromRGBO(64, 174, 161, 1),
  };

  MaterialColor cutomColor = MaterialColor(0xFF40AEA1, color);
}
