import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatsappclone/screens/otpscreen.dart';
import 'package:whatsappclone/widgets/uihelper.dart';

class Login extends StatefulWidget {
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController countrycodecontroller =TextEditingController();
  TextEditingController countrynumbercontroller= TextEditingController();
  String selectcountry ="ENG";

  List<String>countries =["ENG","AUS","SA","SL"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        elevation: 0,
        title: UiHelper.CustomText(
          text: "Enter Your phone number",
          color: Colors.green,
          fontweight: FontWeight.bold,
          height: 20,
        ),
      ),
      body: Column(
        children:[ Padding(
          padding: EdgeInsets.symmetric(horizontal: 30),
          child: RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              text: 'whatsapp will need to verify your phone number ',
              style: TextStyle(color: Colors.grey,fontSize: 16),
              children: [
                TextSpan(
                  text: "Carrier charges may apply\n",
                  style: TextStyle(color: Colors.grey,fontSize: 16),
                ),

                TextSpan(
                  text:"What's my number",
                  style: TextStyle(color: Colors.green,fontSize: 16)
                )
              ],
            ),
          ),
        ),
         SizedBox(height: 50,),
          Padding(padding: EdgeInsets.only(left:60,right: 60),
            child: DropdownButtonFormField(items: countries.map((String country){
              return DropdownMenuItem(child: Text(country.toString()),value :country);
            }).toList(), onChanged: (value){
              setState(() {
                selectcountry =value!;
              });

            },value: selectcountry,decoration: InputDecoration(enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.green)
            )),),
          ),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children:[ SizedBox(width: 40,
                child: TextField(
                  controller: countrycodecontroller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    prefix: Text('+'),
                    hintText: '92',border: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.green)
                  ),focusedBorder:UnderlineInputBorder(borderSide: BorderSide(color: Colors.green))
                  ),
                )),
              SizedBox(width: 10,),
              SizedBox(width: 200,
              child: TextFormField(
                controller: countrynumbercontroller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.green))
                ),
              ),)
    ],
          ),
    ],
      ),
      floatingActionButton: UiHelper.CustomButton(callback: (){
        login(countrynumbercontroller.text.toString());
      }, buttonname: 'Next'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
  login(String countrynumbercontroller){
    if(countrynumbercontroller == ""){
      return ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Enter phone number",style: TextStyle(color: Colors.green),),));
    }
    else
      {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Otpscreen(countrynumbercontroller: countrynumbercontroller,),));
      }
    
  }
}
