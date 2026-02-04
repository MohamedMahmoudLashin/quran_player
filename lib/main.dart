import 'package:flutter/material.dart';
import 'package:quran/screen/quran.dart';

void main(){

  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'QuranPlayer',
        initialRoute:'/',
        routes: {
          '/':(context)=> QuranPlayer()
        }
    );
  }
}


