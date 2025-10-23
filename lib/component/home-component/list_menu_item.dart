import 'package:flutter/material.dart';

class MenuItem extends StatelessWidget {
  String imgUrl, title, routePath;

  MenuItem(
      {@required this.imgUrl, @required this.title, @required this.routePath});

  @override
  Widget build(BuildContext context) {
    return FlatButton(
      onPressed: () {
        if (routePath != null) {
          Navigator.pushNamed(context, routePath,);
        }
        ;
      },
      child: Container(
        alignment: Alignment.center,
        margin: EdgeInsets.all(10),
        height: MediaQuery.of(context).size.height * 0.12,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          boxShadow: [
            BoxShadow(offset: Offset(2, 4), blurRadius: 6, color: Colors.grey)
          ],
        ),
        child: ListTile(
          leading: Image.asset(imgUrl),
          title: Text(title),
          trailing: Icon(Icons.arrow_forward_ios),
        ),
      ),
    );
  }
}
