import 'package:flutter/material.dart';

class BrandLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.45,
      padding: EdgeInsets.all(20),
      alignment: Alignment.bottomCenter,
      child: Image.asset('lib/assets/images/logoIcon.png', scale: 4,),
    );
  }
}
