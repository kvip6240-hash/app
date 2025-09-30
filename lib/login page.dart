import 'package:app1/botnav.dart';
import 'package:app1/home.dart';
import 'package:app1/singup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class login extends StatefulWidget {
  const login({super.key});


  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final _krishna =GlobalKey<FormState>();

  bool show = false;
  bool showw = false;

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  Sce() {
    setState(() {
      email.text.isNotEmpty && password.text.isNotEmpty ? show = true : show = false;
    });
  }
  create() async
  {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.text,
        password: password.text);
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>bot()));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("login successfully")));
  }




  final GoogleSignIn  googleSignIn = GoogleSignIn(
    clientId:
    '1004921881723-4rka427ku390k0ci9pnpij79ls243a2b.apps.googleusercontent.com',
  );

  Future<User?> signInWithGoogle(BuildContext context) async {
    FirebaseAuth _auth = FirebaseAuth.instance;
    try {
      UserCredential userCredential;
      if (kIsWeb) {
        var googleProvider = GoogleAuthProvider();
        userCredential = await _auth.signInWithPopup(googleProvider);
      } else {
        GoogleSignInAccount googleUser = (await GoogleSignIn().signIn())!;
        final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;
        final googleAuthCredential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        userCredential = await _auth.signInWithCredential(googleAuthCredential);
      }
      final user = userCredential.user;
      if (user != null) {
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
            builder: (context)=>bot()),(route)
        {
          return false;
        });

      }
    } catch (e) {
      print(e);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SafeArea(
        child: Form(
          key: _krishna,
          child: Container(
            height:double.infinity,
            width: double.maxFinite,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("assets/login.jpeg"),fit:BoxFit.fill)
            ),
            child: Column(
              children: [
                Text("LOGIN",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 40),),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                   controller:email,
                    onChanged: (i){
                    Sce();
                    },
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      prefixIcon:Icon(Icons.email),
                      hintText: "ENTER YOUR EMAIL",
                      border: OutlineInputBorder(),
                    ),
                    validator: (Input){
                     if (Input!.isEmpty||Input==null||Input.length<2)
                     {
                       return"pleaes enter valid email";
                     }
                     return null;
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                   controller: password,
                    obscureText: !showw,
                   // onChanged: (I){
                   //   Sce();
                   // },
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.password),
                      suffixIcon: IconButton(
                          onPressed: (){
                            setState(() {
                              showw=!showw;
                            });
                          },
                          icon:Icon(showw ? Icons.visibility : Icons.visibility_off)),
                      hintText: "ENTER THE PASSWORD",
                      border: OutlineInputBorder(),
                    ),
                      validator:(input){
                        if(input == null || input.isEmpty)
                        {
                          return "pleace enter the valid password";
                        }
                        return null;
                      }
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(onPressed: (){
                    if(_krishna.currentState!.validate())
                      create();
                  }, child:Text("LOGIN") ),
                ),Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(onPressed: (){
                  Navigator.push(context,MaterialPageRoute(builder:(context)=>Signuppgae()));
                  }, child: Text("create account")),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(onPressed: (){
                    signInWithGoogle(context);
                  }, child: Text("sign with google")),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
