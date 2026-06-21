import 'dart:async';


import 'package:flutter/material.dart';

import 'LoadingScreen.dart';

class Splashscreen extends StatefulWidget{
  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 4),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Loadingscreen(),));

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image(image: AssetImage('assets/logo.png')
          )),
          SizedBox(height: 15,),
          Image(image: AssetImage('assets/text.png'))

        ],
      ),


    );
  }
}