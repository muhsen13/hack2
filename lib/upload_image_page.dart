import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io'; // Required for File

class UploadImagePage extends StatefulWidget {
  static File? selectedImage;
  const UploadImagePage({super.key});

  @override
  State<UploadImagePage> createState() => _UploadImagePageState();
}

class _UploadImagePageState extends State<UploadImagePage> {

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _body(),
      floatingActionButton: FloatingActionButton(child: Icon(Icons.upload),onPressed: pickImageFromGallery) ,);
  }

Widget _body(){
return UploadImagePage.selectedImage == null
    ? SafeArea(child: const Text('No image selected.'))
    : SafeArea(child: Center(child: Image.file(UploadImagePage.selectedImage!)));
}

  
Future<void> pickImageFromGallery() async {
  final picker = ImagePicker();
  final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

  if (pickedFile != null) {
    setState(() {
      UploadImagePage.selectedImage = File(pickedFile.path);
      
    });
      
  }
}
}