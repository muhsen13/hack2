import 'package:flutter/material.dart';
import 'package:hack2/Database.dart';
import 'package:hack2/history_page.dart';
import 'package:hack2/mainPage.dart';
import 'package:hack2/take_image_page.dart';
import 'package:hack2/upload_image_page.dart';
import 'dart:io';

import 'package:hive_flutter/hive_flutter.dart'; // Required for File


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int pageIndex = 0;
  
  final _myBox = Hive.box("mybox2");
  final Database db = Database();

  List<Widget> bodys = [];
  File? selectedImage;


  void _navigateBottomBar(int index){
    setState(() {
      pageIndex = index;
    });
  }

   @override
 void initState() {
    // First time starting the application

     if(_myBox.get("TODOLIST")==null){
       db.createInitialData();
     }else{

       db.loadData();
     }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    
     bodys = [Mainpage(db: db,),UploadImagePage(),TakeImagePage(),HistoryPage(db: db)];
    return Scaffold(
      body:  bodys[pageIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pageIndex,
        onTap: _navigateBottomBar,
        type: BottomNavigationBarType.fixed,
        items: 
        [BottomNavigationBarItem(icon:Icon(Icons.home),label: "home"),
        BottomNavigationBarItem(icon:Icon(Icons.upload),label: "upload"),
        BottomNavigationBarItem(icon:Icon(Icons.camera),label: "camera",),
        BottomNavigationBarItem(icon:Icon(Icons.history),label: "history")] 
        ));
    }
}
