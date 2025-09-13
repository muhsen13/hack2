import 'package:flutter/material.dart';
import 'package:hack2/Database.dart';
import 'package:hack2/results_dialog.dart';
import 'package:hack2/take_image_page.dart';
import 'package:hack2/upload_image_page.dart';

class Mainpage extends StatefulWidget {
  final Database db;
  const Mainpage({super.key,required this.db});

  @override
  State<Mainpage> createState() => _MainpageState();
}

class _MainpageState extends State<Mainpage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Column(
        //mainAxisAlignment: MainAxisAlignment.spaceAround,

        crossAxisAlignment: CrossAxisAlignment.center,
        children: [ 
          SizedBox(height: 40,),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.end,
          //   children: [
          //     ElevatedButton(onPressed: (){
                
          //     }, child: Icon(Icons.dark_mode)),
          //   ],
          // ),
          SizedBox(height: 60,),
          Center(child: Text("Welcome",style: TextStyle(fontSize: 42))),
          SizedBox(height: 100,),
          Icon(Icons.fingerprint,size: 150,),
          SizedBox(height: 100,),
          Center(child: Text("for OS limitations we can't use the default phone fingerprint, please take a close picture to your finger with the camera or upload a previously saved picture.",textAlign: TextAlign.center,)),
          SizedBox(height: 30,),
          MaterialButton(onPressed: buttonOnPressed(),elevation: 10,height: 50,disabledColor: const Color.fromARGB(255, 117, 117, 117),shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(18))),child: Text("Submit fingerprint",style: TextStyle(fontSize: 15),),)
          ]
      )
    );
  }
  VoidCallback? buttonOnPressed() {
    if(UploadImagePage.selectedImage!=null || TakeImagePage.takenImage!=null){
      return (){
        //Add to the history
        List l =  ["data1","data2",DateTime.now().toString()] ;
        widget.db.toDoList.add(l);
        widget.db.updateDataBase();

        showDialog(context: context, builder: (context) {
          return ResultsDialog(loading: true);
        },);
      };
    }
    return null;
  }
}