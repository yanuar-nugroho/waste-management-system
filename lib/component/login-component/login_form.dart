import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/provider/userProvider.dart';
import 'package:neraca_limbah_pelindo/services/services.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:neraca_limbah_pelindo/provider/init-provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginForm extends StatefulWidget {
  @override
  _LoginFormState createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  SharedPreferences preferences;

  final _formKey = GlobalKey<FormState>();

  void checkIsLoggedIn()async{
    preferences = await SharedPreferences.getInstance();
    if (preferences.getString('token') != null) {
      Navigator.pushNamedAndRemoveUntil(context, '/splash-login', (Route route)=>false);
    }
  }
  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkIsLoggedIn();
  }

  ProgressDialog pr;

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    pr = ProgressDialog(context, type: ProgressDialogType.Normal);
    pr.style(
      message: 'Tunggu sebentar ...',
      progressWidget: CircularProgressIndicator(),
      progressTextStyle: TextStyle(
        color: Theme.of(context).primaryColor,
      )
    );
    return Container(
      height: MediaQuery.of(context).size.height * 0.45,
      width: MediaQuery.of(context).size.width * 0.7,
      child: Form(
        key: _formKey,
          child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(child: Text('Please Login To Continue')),
          ),
          TextFormField(
            controller: usernameController,
            validator: (val){
              if (val.isEmpty) {
                return 'Username is empty';
              }
              return null;
            },
            // keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: 'Username',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10)))),
          ),
          TextFormField(
            controller: passwordController,
            validator: (val){
              if (val.isEmpty) {
                return 'Password is empty';
              }
                return null;
            },
            obscureText: true,
            decoration: InputDecoration(
              hintText: 'Password',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(10),
                        bottomRight: Radius.circular(10)))),
          ),
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.all(10),
            child: Text('', style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),),
          ),
          Container(
            // padding: EdgeInsets.symmetric(vertical: 10),
            child: FlatButton(
              onPressed: () {
                
                if (_formKey.currentState.validate()) {
                  pr.show();
                  print('executeed');
                  Services().postLogin(usernameController.text, passwordController.text).then((val){
                    pr.hide();
                    if (val['api_status'] == 1) {
                      userProvider.add(val['nama'], val['nama_privilege']);
                      // Provider.of<InitProvider>(context).getTheData();
                      Navigator.pushNamedAndRemoveUntil(context, '/splash-login', (Route route)=>false);
                    }else{
                      showDialog(context: context, child: AlertDialog(
                        title: Text('Something wrong'),
                        content: Text('${val['api_message']}'),
                        actions: <Widget>[FlatButton(onPressed: ()=>Navigator.pop(context), child: Text('Ok'))],
                      ));
                    }
                  });
                }
              },
              child: Container(
                height: MediaQuery.of(context).size.height * 0.065,
                width: MediaQuery.of(context).size.width * 1,
                child: Text("Login", style: TextStyle(color: Colors.white, fontSize: 20),),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Theme.of(context).primaryColor
                ),
              ),
            ),
          )
        ],
      )),
    );
  }
}