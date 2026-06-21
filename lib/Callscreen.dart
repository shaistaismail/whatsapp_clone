import 'package:flutter/material.dart';

class CallScreen extends StatelessWidget {
  const CallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return const ListTile(
          leading: CircleAvatar(
            child: Icon(Icons.person),
          ),
          title: Text("User"),
          subtitle: Text("Yesterday, 8:30 PM"),
          trailing: Icon(
            Icons.call,
            color: Colors.green,
          ),
        );
      },
    );
  }
}