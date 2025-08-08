import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatsappclone/screens/profileinfoscreen.dart';
import 'package:whatsappclone/widgets/uihelper.dart';

class Otpscreen extends StatelessWidget {
  final String countrynumbercontroller;
   Otpscreen({super.key, required this.countrynumbercontroller});
  TextEditingController otp1 =TextEditingController();
  TextEditingController otp2 =TextEditingController();
  TextEditingController otp3 =TextEditingController();
  TextEditingController otp4 =TextEditingController();
  TextEditingController otp5 =TextEditingController();
  TextEditingController otp6 =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(

          children: [
            SizedBox(height: 80),
            UiHelper.CustomText(
              text: "Verify my number",
              height: 20,
              color: Colors.green,
              fontweight: FontWeight.bold,
            ),
            SizedBox(height: 30,),
            UiHelper.CustomText(
              text: "you have tried to register +92${countrynumbercontroller}",
              height: 15,

            ),
            UiHelper.CustomText(
              text: "recently. wait before requesting an sms or call  ",
              height: 15,

            ),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
              UiHelper.CustomText(
                text: "with your code  ",
                height: 15,

              ),
              GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                },
                child: UiHelper.CustomText(
                    text: "Wrong number",
                    height: 15,
                    color: Colors.green

                ),
              )
            ],),
            SizedBox(height: 20,),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
              UiHelper.CustomContainer(otp1),
              SizedBox(width: 10,),
              UiHelper.CustomContainer(otp2),
              SizedBox(width:  10,),
              UiHelper.CustomContainer(otp3),
              SizedBox(width: 10,),
              UiHelper.CustomContainer(otp4),
              SizedBox(width: 10,),
              UiHelper.CustomContainer(otp5),
              SizedBox(width: 10,),
              UiHelper.CustomContainer(otp6),


            ],),
            SizedBox(height: 30,),
            UiHelper.CustomText(text:"Didn't recieve code?" , height: 15,color: Colors.green)

          ],
        ),
      ),
      floatingActionButton: UiHelper.CustomButton(callback: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Profileinfoscreen()));
      }, buttonname: 'Next'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
