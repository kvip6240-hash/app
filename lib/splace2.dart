import 'dart:async';

//import 'package:dragon1/profile.dart';
//import 'package:dragon1/theme.dart';
import 'package:app1/login%20page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'botnav.dart';
import 'home.dart';

//import 'botn.dart';
//import 'botnov.dart';
//import 'home.dart';
//import 'image pic 1.dart';
//import 'list one.dart';
//import 'login.dart';


class arms extends StatefulWidget {
  const arms({super.key});

  @override
  State<arms> createState() => _armsState();
}

class _armsState extends State<arms> {

  var user = FirebaseAuth.instance.currentUser;
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2),() {
      if(user !=null){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>bot()));
      }else{
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>login()));
      }
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

        body: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(),
            image: DecorationImage(image:AssetImage("assets/phonix1.png"),fit: BoxFit.fill),
          ),
        )
    );
  }
}