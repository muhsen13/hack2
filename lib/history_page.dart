import 'package:flutter/material.dart';
import 'package:hack2/Database.dart';
import 'package:hack2/history_page_tile.dart';

class HistoryPage extends StatefulWidget {
  final Database db;
  const HistoryPage({super.key,required this.db});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _body(),
    );
  }
  Widget _body(){
    return ListView.builder(
      itemCount: widget.db.toDoList.length,
      itemBuilder: (context, index) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: HistoryPageTile(percentage: widget.db.toDoList[widget.db.toDoList.length-index-1][0],latency: widget.db.toDoList[widget.db.toDoList.length-index-1][1],Date:  widget.db.toDoList[widget.db.toDoList.length-index-1][2]),
      );
    },);
  }
}