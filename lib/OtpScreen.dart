
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'ProfileScreen.dart';

class Otpscreen extends StatefulWidget{
  @override
  State<Otpscreen> createState() => _OtpscreenState();
}

class _OtpscreenState extends State<Otpscreen> {
  String country='Pakistan';
  List<String>countreis=['India ', 'Itally', 'Doubi', 'Germany'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Text('Verify Your  Phone Number', style: TextStyle(fontSize: 25, color:  Colors.green, fontWeight: FontWeight.bold),)),
          SizedBox(height: 10,),
          Center(child: Text('Enter your PhoneNumber ')),
          SizedBox(height: 30,),
          Row(
            mainAxisAlignment:  MainAxisAlignment.center,
            spacing: 8,
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: TextField(
                ),
              ),
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: TextField(

                ),
              ),
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: TextField(

                  ),
                ),
              ),
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(child: TextField()),
              ),
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(child: TextField()),
              ),
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(child: TextField()),
              ),
            ],
          ),
          SizedBox(height: 35,),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButton(

                      items: [
                        DropdownMenuItem(
                            value: countreis,
                            child: Text('India')),
                        DropdownMenuItem(
                            value:  countreis,
                            child: Text('Italy')),
                        DropdownMenuItem(
                            value: countreis,
                            child: Text('Doubi')),
                        DropdownMenuItem(
                            value: countreis,
                            child: Text('Germany')),
                      ],
                      onChanged: (value){
                        setState(() {
                          countreis=value!;
                        });

                      }),
                ),
              ],
            ),
          ),
          SizedBox(height: 20,),
          SizedBox(
            width: 300,
            child: TextField(
              decoration:  InputDecoration(
                hintText: '+92',
              ),
            ),
          ),
          SizedBox(height: 10,),
          Text('Carrier charges may apply'),
          SizedBox(height: 50,),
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
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Profilescreen()));
                  }, child: Text('Next', style: TextStyle(fontSize: 25, color: Colors.black),)),
            ),
          ),
        ],
      ),
    );
  }
}