import 'package:flutter/material.dart';

class TopButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.08,
          vertical: MediaQuery.of(context).size.height * 0.02),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          RaisedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/list-gedung');
            },
            color: Theme.of(context).primaryColor,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Icon(
                  Icons.add,
                  color: Colors.white,
                ),
                Text(
                  'Tambah',
                  style: TextStyle(color: Colors.white),
                )
              ],
            ),
          ),
          IconButton(
              icon: Icon(
                Icons.refresh,
                size: 35,
                color: Colors.black,
              ),
              onPressed: () {})
        ],
      ),
    );
  }
}
