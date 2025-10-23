import 'package:flutter/material.dart';

class BackgroundProfile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          height: MediaQuery.of(context).size.height * 0.34,
          color: Theme.of(context).primaryColor,
        ),
        Container(
          height: MediaQuery.of(context).size.height * 0.44,
          color: Colors.white,
        ),
      ],
    );
  }
}
