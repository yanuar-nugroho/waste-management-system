import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/provider/userProvider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileCard extends StatefulWidget {
  @override
  _ProfileCardState createState() => _ProfileCardState();
}

class _ProfileCardState extends State<ProfileCard> {
  SharedPreferences preferences;

  String nama, privilege, email_address;

  getPreference() async {
    print('executed');
    preferences = await SharedPreferences.getInstance();
    setState(() {
      nama = preferences.getString('nama');
      email_address = preferences.getString('email_address');
      privilege = preferences.getString('privilege');
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    getPreference();
    super.initState();
    getPreference();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      width: MediaQuery.of(context).size.width * 0.8,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 10)]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          CircleAvatar(
            radius: MediaQuery.of(context).size.width * 0.15,
            backgroundImage: AssetImage('lib/assets/images/avatar.png'),
          ),
          Container(
            child: Column(
              children: <Widget>[
                Text(
                  '${nama}',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: MediaQuery.of(context).size.width * 0.07,
                      fontWeight: FontWeight.w500),
                ),
                Text(
                  '${privilege}',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: MediaQuery.of(context).size.width * 0.05,
                      fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
          Text(
            '${email_address}',
            style: TextStyle(
                color: Colors.black, fontSize: MediaQuery.of(context).size.width * 0.05, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
