import 'package:flutter/material.dart';

class ResultsDialog extends StatefulWidget {
  bool loading;
  ResultsDialog({super.key,required this.loading});
  
  @override
  State<ResultsDialog> createState() => _ResultsDialogState();
}

class _ResultsDialogState extends State<ResultsDialog> {
  @override
  Widget build(BuildContext context) {
    if(!widget.loading) {
      return Center(
        child: Container(
          height: 130,
          decoration: ShapeDecoration(color: Theme.of(context).colorScheme.primaryContainer,shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(7)))),
          child: Padding(
            padding: EdgeInsetsGeometry.all(7),
            child: Column(
            
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Results",style: TextStyle(color: Theme.of(context).colorScheme.primary),),
                  SizedBox(height: 30,),
                  Text("Similarity Percentage : 00%",style:TextStyle(color: Theme.of(context).colorScheme.primary)),
                  SizedBox(height: 10,),
                  Text("latency : 0 sec",style:TextStyle(color: Theme.of(context).colorScheme.primary)),

                ],
              ),
          ),
        ),
      );
      }else{
        return  Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            height: 70,
            width: 70,
          decoration: ShapeDecoration(color: Theme.of(context).colorScheme.primaryContainer ,shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(7)))),
            child: SizedBox(height: 50,width: 50,child: Center(child: CircularProgressIndicator()))
            
            ),
        ));
      }
  }
}