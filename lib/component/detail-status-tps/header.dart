import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class Header extends StatelessWidget {
  String name;
  double percentage;
  double presentaseBerat;
  double presentaseVolume;
  Header({@required this.presentaseBerat, this.presentaseVolume, this.name});
  @override
  Widget build(BuildContext context) {
    print(percentage);
    return Container(
      height: MediaQuery.of(context).size.height * 0.3,
      width: MediaQuery.of(context).size.height * 1,
      // color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              '$name',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 26,
              ),
            ),
          ),
          // Text(
          //   '(Jl. Pandanaran No 43 Kota Semarang)',
          //   style: TextStyle(
          //     fontWeight: FontWeight.w300,
          //     fontSize: 14,
          //   ),
          // ),
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * .1,
                vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  'Berat : ${(presentaseBerat * 100).toInt()}/100',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                buildPecentage(presentaseBerat, context),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Volume : ${(presentaseVolume * 100).toInt()}/100',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                buildPecentage(presentaseVolume, context),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildPecentage(double percentage, BuildContext context) {
    return LinearPercentIndicator(
      backgroundColor: Colors.grey[300],
      alignment: MainAxisAlignment.center,
      lineHeight: 18.0,
      width: MediaQuery.of(context).size.height * 0.4,
      percent: percentage,
      progressColor: percentage < .5
          ? Colors.green
          : (percentage > .49 && percentage < .7)
              ? Colors.yellow
              : (percentage >= .7 && percentage < .9)
                  ? Colors.orange
                  : (percentage > .8) ? Colors.red : (percentage == null) ? Colors.transparent : Colors.transparent,
    );
  }
}
