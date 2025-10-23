import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/login-component/brand_logo.dart';
import 'package:neraca_limbah_pelindo/component/login-component/login_form.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
              child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            BrandLogo(),
            LoginForm(),
          ],
        ),
      ),
    );
  }
}
