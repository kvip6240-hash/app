import 'package:app1/login%20page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'main.dart';


class home1 extends StatefulWidget {
  const home1({super.key});

  @override
  State<home1> createState() => _home1State();
}

class _home1State extends State<home1> {

  var user = FirebaseAuth.instance.currentUser;
  List <String> a  = [];

  TextEditingController name = TextEditingController();
  TextEditingController password = TextEditingController();

  add()
  {
    String text1 = name.text;
    String text2 = password.text;

    a.add("$text1\n$text2");

    setState(() {

    });
    _saveItems();
  }


  route(String data)
  {
    Navigator.push(context, MaterialPageRoute(builder: (context)=>qwe(data: data))).
    then((editValue){
      setState(() {
        a[a.indexWhere((element)=>element==data)]=editValue;
      });
    });
  }

  void initState(){
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async{
    final SharedPreferences Prefs = await SharedPreferences.getInstance();
    setState(() {
      a= Prefs.getStringList('myListViewData') ?? [];
    });
  }

  Future<void> _saveItems() async{
    final SharedPreferences Prefs =await SharedPreferences.getInstance();
    await Prefs.setStringList('myListViewData', a);
  }



  @override
  Widget build(BuildContext context) {
    var themePro = Provider.of<ThemePr>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(user!.email.toString()),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: name,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "Enter your Name",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: password,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.password),
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "Enter your Phone Number",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 40,),
            ElevatedButton(onPressed: add, child: Text("Click")),
        
        
            Expanded(
              child: ListView.builder(
                  itemCount: a.length,
                  itemBuilder: (BuildContext,index){
                    return Container(
                      color: Colors.grey,
                      child: ListTile(
                        onTap: ()
                        {
                          route(a[index]);
                        },
                        title: Text(a[index]),
                        trailing: InkWell(
                            onTap: () {
                              setState(() {
                                a.removeAt(index);
                              });
                              _saveItems();
                            },
                            child: Icon(Icons.delete)),
                      ),
        
                    );
        
                  }),
            ),

          ],
        ),
      ),
    );
  }
}



class qwe extends StatefulWidget {
  String data;
  qwe({super.key,required this.data});

  @override
  State<qwe> createState() => _qweState();
}

class _qweState extends State<qwe> {

  TextEditingController name = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  void initState() {

    List lis = widget.data.split("\n");

    name = TextEditingController(text: lis[0]);
    password = TextEditingController(text: lis[1]);

    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(controller: name,

            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(controller: password,),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (){

              String editValue = "${name.text}\n${password.text}";
              Navigator.pop(context,editValue);
            }, child: Text("update")),
          ),
        ],
      ),
    );
  }
}