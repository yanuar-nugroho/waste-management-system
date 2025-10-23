import 'package:flutter/material.dart';
import 'package:neraca_limbah_pelindo/component/status-tps/list_tps_status.dart';


class StatusTPS extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Status TPS',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: Theme.of(context).iconTheme,
      ),
      body:ListStatusTPS(),
    );
  }
}
