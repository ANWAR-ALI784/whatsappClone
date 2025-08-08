import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatsappclone/screens/login.dart';
import 'package:whatsappclone/widgets/uihelper.dart';

class Onboardingscreen extends StatelessWidget {
  const Onboardingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/whatsappcall.png"),
          Text("Welcome To Whatsapp",style: TextStyle(fontWeight: FontWeight.bold),),
            SizedBox(height: 20,),
            Padding(padding: EdgeInsets.symmetric(horizontal: 30),
              child: RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                      text: 'whatsapp will need to verify your phone number',style: TextStyle(color: Colors.grey),
                      children: [
                        TextSpan(text: "What's my number",style: TextStyle(color: Colors.green)),
        
        
                      ]
                  )),
            ),


          ],
        ),

      ),
      floatingActionButton: UiHelper.CustomButton(callback: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
      }, buttonname: 'Agree And Continue'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat
    );
  }
}
