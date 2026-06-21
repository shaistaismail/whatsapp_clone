
import 'package:flutter/material.dart';

import 'OtpScreen.dart';

class Loadingscreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Image(image: AssetImage('assets/whatsapp.png'))),
          SizedBox(height: 20,),
          Center(child: Image(image: AssetImage('assets/lod.png'))),
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Read our.',),
              Text('Privacy  Policy', style: TextStyle(color:  Colors.green, ),),
              Text('"Tap "Agree and Continue" to "'),


            ],
          ),
          Row(
            mainAxisAlignment:  MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(' Accept The ', textAlign: TextAlign.left,),
              Text('Teams and Services', style: TextStyle(color:  Colors.green),),
            ],
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              width: double.infinity,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:  Colors.green,
                    shape:  RoundedRectangleBorder(),
                  ),
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Otpscreen(),));
                  }, child: Text('AGREE AND CONTINUE', style: TextStyle(fontSize: 25, color: Colors.black),)),
            ),
          ),

        ],
      ),

    );
  }

}