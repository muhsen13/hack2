import 'package:flutter/material.dart';

class HistoryPageTile extends StatelessWidget {

  final String percentage;
  final String latency;
  final String Date;
  const HistoryPageTile({super.key,required this.Date,required this.latency,required this.percentage});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Container(
          decoration: ShapeDecoration(color: Theme.of(context).colorScheme.onSecondary,shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(7)))),
          height: 100,
          child: Column(
            
            children: [
              Text("percentage : $percentage %"),
              Text("latency : $latency sec"),
              Text("Date : $Date "),
          
            ],
          ),
        ),
      ),
    );
  }
}