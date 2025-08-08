import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsappclone/widgets/uihelper.dart';

class Profileinfoscreen extends StatefulWidget {
   Profileinfoscreen({super.key});

  @override
  State<Profileinfoscreen> createState() => _ProfileinfoscreenState();
}

class _ProfileinfoscreenState extends State<Profileinfoscreen> {
  TextEditingController nameCountroller =TextEditingController();

  File? pickedimage;
 //? may or may not
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 80,),
            UiHelper.CustomText(text: 'Profile Info', height: 20,fontweight: FontWeight.bold,color:Colors.green ),
            SizedBox(height: 20,),
            UiHelper.CustomText(text: 'Please provide your name and an optional', height: 16,),
            UiHelper.CustomText(text: 'Profile photo', height: 16,),
            SizedBox(height: 20,),
            GestureDetector(
              onTap: (){
                _openBottom(context);
              },
              child: pickedimage==null?CircleAvatar(
                radius: 104,
                backgroundColor: Colors.grey.shade300,
                child: Image.asset("assets/images/camera.png",height: 60,fit: BoxFit.cover,color: Colors.grey.shade400,),
              ):CircleAvatar(
                radius: 80,
                backgroundImage: FileImage(pickedimage!),
              ),
            ),
            SizedBox(height: 20,),
            SizedBox(width: 300,
              child: TextField(
                controller: nameCountroller,
                decoration: InputDecoration(
                  hintText: 'Type your name here',
                   suffixIcon: Icon(Icons.emoji_emotions_outlined,color: Colors.grey.shade300,),
                   border: UnderlineInputBorder(borderSide: BorderSide(color: Colors.green),),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.green)),
                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.green))
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: UiHelper.CustomButton(callback: (){}, buttonname: "Next"),
      floatingActionButtonLocation:FloatingActionButtonLocation.centerFloat,
    );
  }

  _openBottom(BuildContext context){
    return showModalBottomSheet(context: context, builder:(BuildContext context){
      return Container(
          width: 500,
          height: 300,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           IconButton(onPressed: (){
             _pickImage(ImageSource.camera);
           }, icon:  Icon(Icons.camera_alt_outlined,size: 50,color: Colors.green,),),
            SizedBox(width: 10,),
            IconButton(onPressed: (){_pickImage(ImageSource.gallery);}, icon: Icon(Icons.image,size: 50,color: Colors.green,),),
          ],
        ),
      );
    });
  }

  _pickImage( ImageSource imagesource)async{
   try{
     final photo = await ImagePicker().pickImage(source: imagesource);
    if(photo == null){
      return;}
      final tempimage = File(photo.path);
      setState(() {
     pickedimage=tempimage;
      });

   }
   catch(ex){
return ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(ex.toString()) ));
   }
  }
}
