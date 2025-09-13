import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
//import 'package:fluttertoast/fluttertoast.dart';


class TakeImagePage extends StatefulWidget {
  static File? takenImage;
  TakeImagePage({super.key});

  @override
  State<TakeImagePage> createState() => _TakeImagePageState();
}

class _TakeImagePageState extends State<TakeImagePage> {
  List<CameraDescription> cameras = [];
  CameraController? cameraController;
  int? cameraIndex = 0;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("everything almost fully initialized");
    _setupCameraController();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildUI(),
      floatingActionButton: FloatingActionButton(child: Icon(Icons.change_circle) ,onPressed: (){
        if(cameraController==null || cameraController?.value.isInitialized==false){

        }
        else{
          if(cameraIndex!=null){
            setState(() {
              cameraIndex = cameraIndex!+1;
          if(cameraIndex! >= cameras.length){
            cameraIndex = 0;
          }
          cameraController?.setDescription(cameras[cameraIndex!]);
        });
          }
        }
      }),
    );
  }
//   void showFlutterToast() {
//   Fluttertoast.showToast(
//     msg: "image is taken and saved for submission",
//     toastLength: Toast.LENGTH_SHORT, // Duration: short or long
//     gravity: ToastGravity.BOTTOM, // Position: top, bottom, center
//     backgroundColor: Colors.black54, // Customizable background color
//     textColor: Colors.white, // Customizable text color
//     fontSize: 16.0,
//   );
// }

  Widget _buildUI(){
    if(cameraController==null || cameraController?.value.isInitialized==false){
      return const Center(child: CircularProgressIndicator(),
      );
    }
    return SafeArea(child: SizedBox.expand(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(onTap: ()async{
            XFile pic = await cameraController!.takePicture();
            TakeImagePage.takenImage = File(pic.path);
            //showFlutterToast();
            

          },
          child: CameraPreview(cameraController!))
        ],
      ),
    ));
  }

  Future<void> _setupCameraController() async {
    List<CameraDescription> _cameras = await availableCameras();
    cameraIndex = 0;
    print("cameras : ");
    print(_cameras.toString());
    if(_cameras.isNotEmpty){
      setState(() {
        cameras = _cameras;
        cameraController = CameraController(cameras[cameraIndex!],ResolutionPreset.max);
      });
      cameraController?.initialize().then((_) {
        setState(() {
          
        });
      });
    }
  }
}