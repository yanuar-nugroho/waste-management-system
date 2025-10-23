import 'package:flutter/material.dart';

class BuildTopButton extends StatefulWidget {
  @override
  BuildTopButtonState createState() => BuildTopButtonState();
}

class BuildTopButtonState extends State<BuildTopButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Container(
            child: Row(
              children: <Widget>[
                Checkbox(value: true, onChanged: (val) {}),
                Text('Pilih Semuanya')
              ],
            ),
          ),
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadius.circular(50)
            ),
            child: Icon(
              Icons.filter_list,
            ),
          ),
        ],
      ),
    );
  }
}
