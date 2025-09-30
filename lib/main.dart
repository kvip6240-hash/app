import 'package:app1/spl2.dart';
import 'package:app1/splace2.dart';
import 'package:app1/text%20page.dart';
import 'package:app1/whatsapp.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'botnav.dart';
import 'chat page.dart';
import 'demoo.dart';
import 'firebase_options.dart';
import 'home.dart';
import 'login page.dart';

Future<void> main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ChangeNotifierProvider(create: (context)=>ThemePr(),
      child:  MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var themePro = Provider.of<ThemePr>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themePro.darkmode ? ThemeData.dark() : ThemeData.light(),
    home: spl(),
    );
  }
}



class ThemePr extends ChangeNotifier {
  bool darkmode = true;

  ThemePr() {
    loadTheme();
  }

  void update({required bool dark}) async {
    darkmode = dark;
    notifyListeners();
    final Prefs = await SharedPreferences.getInstance();
    await Prefs.setBool('isDarkMode', darkmode);
  }

  void loadTheme() async {
    final Prefs = await SharedPreferences.getInstance();
    darkmode = Prefs.getBool('isDarkMode') ?? true;
    notifyListeners();
  }
}