import 'package:flutter/material.dart';
import 'package:hack2/home_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  
  await Hive.initFlutter();
  await Hive.openBox('mybox2');
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return mainMainApp(); 
  }
}
class mainMainApp extends StatefulWidget {
  mainMainApp({super.key});

  @override
  State<mainMainApp> createState() => _mainMainAppState();
}

class _mainMainAppState extends State<mainMainApp> {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "finger scanner",
      theme: ThemeData(useMaterial3: true,brightness: Brightness.light),
      darkTheme: ThemeData(useMaterial3: true,brightness: Brightness.dark),
      home: HomePage(),
    );
  }
}
