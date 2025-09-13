import 'package:hive_flutter/hive_flutter.dart';
class Database {

  List toDoList =[];
  final _mybox = Hive.box('mybox2');

  void createInitialData(){
    toDoList =[
    ["00","0",DateTime.now().toString()]
    ];
  }

  void loadData(){
    toDoList = _mybox.get("TODOLIST");
  }

  void updateDataBase(){
    _mybox.put("TODOLIST",toDoList);
  }

}