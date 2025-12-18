import 'package:flutter/material.dart';
import 'package:sqflite_app/home.dart';
import 'package:sqflite_app/db.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized;
  DatabaseHelper.instance.initDb;
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}
