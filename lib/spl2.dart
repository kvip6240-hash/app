import 'dart:async';

//import 'package:dragon1/profile.dart';
//import 'package:dragon1/theme.dart';
import 'package:app1/login%20page.dart';
import 'package:app1/whatsapp.dart';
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


class spl extends StatefulWidget {
  const spl({super.key});

  @override
  State<spl> createState() => _splState();
}

class _splState extends State<spl> {

  var user = FirebaseAuth.instance.currentUser;
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3),() {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>what()));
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
            image: DecorationImage(image:AssetImage("assets/what1.png"),fit: BoxFit.fill),
          ),
        )
    );
  }
}