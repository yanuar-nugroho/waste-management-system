import 'package:flutter/material.dart';

class EditProfile extends StatefulWidget {
  @override
  _EditProfileState createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Profil", style: TextStyle(color: Colors.white),),
        iconTheme: Theme.of(context).iconTheme,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
              child: Column(
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  margin: EdgeInsets.all(20),
                  height: MediaQuery.of(context).size.height * 0.14,
                  width: MediaQuery.of(context).size.width * 0.2,
                  child: Image.network('https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500', fit: BoxFit.fitHeight,),
                ),
                Padding(padding: EdgeInsets.all(10), child: Row(
                  children: <Widget>[
                    Text('Ganti Foto', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                    SizedBox(width: 10,),
                    Icon(Icons.edit, color: Colors.black,),
                  ],
                ),)
              ],
            ),
            formBuild('Nama'),
            formBuild('Email'),
            formBuild('Password'),
            formBuild('Tulis Ulang Password'),

            Container(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: FlatButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(context, '/main', (Route route)=>false);
              },
              child: Container(
                height: MediaQuery.of(context).size.height * 0.08,
                width: MediaQuery.of(context).size.width * 0.6,
                child: Text("Ubah", style: TextStyle(color: Colors.white, fontSize: 20),),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Theme.of(context).primaryColor
                ),
              ),
            ),
          )
          ],
        ),
      ),
    );
  }

  Widget formBuild(String title){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
          decoration: BoxDecoration(border: Border.all(width: 2)),
          width: MediaQuery.of(context).size.width * 0.15,
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Text(
            title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),
        ),
        TextField(
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: BorderSide(color: Colors.black)
            )
          ),
        ),
        ],
      ),
    );
  }
}