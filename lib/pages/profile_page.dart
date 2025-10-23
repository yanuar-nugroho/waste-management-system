import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/profile-component/background.dart';
import 'package:neraca_limbah_pelindo/component/profile-component/log_out_button.dart';
import 'package:neraca_limbah_pelindo/component/profile-component/profile_card.dart';
import 'package:neraca_limbah_pelindo/pages/edit_profile.dart';

class Profile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: <Widget>[
          // IconButton(icon: Icon(Icons.edit), onPressed: (){
          //   Navigator.push(context, MaterialPageRoute(builder: (ctx)=>EditProfile()));
          // })
        ],
        // backgroundColor: ,
        iconTheme: Theme.of(context).iconTheme,
        elevation: 0.0,
      ),
      body: Stack(
        children: <Widget>[
          BackgroundProfile(),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                ProfileCard(),
                LogOutButton()
              ],
            ),
          )
        ],
      ),
    );
  }
}