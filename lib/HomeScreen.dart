
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp/Callscreen.dart';
import 'package:whatsapp/ChatScreen.dart';
import 'package:whatsapp/StatusScreen.dart';

class Homescreen extends StatefulWidget{

  const Homescreen({super.key , });

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

   List<Widget>screens=[
     UserListScreen(),
     StatusScreen(),
      CallScreen(),

   ];
  int selectedindex=0;
  void changtab(int index){
    setState(() {
      selectedindex=index;
    });
  }
  @override
  Widget build(BuildContext context) {
     return Scaffold(
       appBar:  AppBar(
         actions:[
           Padding(
             padding: const EdgeInsets.all(22),
             child: Row(
               spacing: 16,
               children: [
                 Icon(Icons.search, size: 35,color: Colors.white,),
                 Icon(Icons.more_horiz, size: 35, color:  Colors.white,),
               ],
             ),
           ),
         ],

         elevation: 5,
         title: Text('WhatsApp', style: TextStyle(fontSize: 15, color: Colors.green ,fontWeight:  FontWeight.bold),),
       ),
       bottomNavigationBar: BottomNavigationBar(
         backgroundColor: Colors.greenAccent,
           currentIndex: selectedindex,
           elevation: 15,
           iconSize: 20,
           onTap: changtab,
           items: [
            BottomNavigationBarItem(
              label: 'Chat',
                icon: Icon(Icons.chat,)),
             BottomNavigationBarItem(
               label: 'UpDates',
                 icon: Icon(CupertinoIcons.refresh)),
             BottomNavigationBarItem(
               label: 'Calls',
                 icon: Icon(

                 Icons.call)),




       ]),
       body: screens[selectedindex],
     );
  }
}