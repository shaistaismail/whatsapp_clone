import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUid = FirebaseAuth.instance.currentUser!.uid;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('status')
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(
            child: Text("No Status Available"),
          );
        }

        var statuses = snapshot.data!.docs;

        return ListView.builder(
          itemCount: statuses.length,
          itemBuilder: (context, index) {
            var data =
            statuses[index].data() as Map<String, dynamic>;

            return ListTile(
              leading: CircleAvatar(
                backgroundImage:
                NetworkImage(data['statusImage']),
              ),
              title: Text(data['userName']),
              subtitle: const Text("Tap to view status"),
              onTap: () async {
                await FirebaseFirestore.instance
                    .collection('status')
                    .doc(statuses[index].id)
                    .collection('viewers')
                    .doc(currentUid)
                    .set({
                  "seenAt": Timestamp.now(),
                });

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ViewStatusScreen(
                      imageUrl: data['statusImage'],
                      userName: data['userName'],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

class ViewStatusScreen extends StatelessWidget {
  final String imageUrl;
  final String userName;

  const ViewStatusScreen({
    super.key,
    required this.imageUrl,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    Future.delayed(
      const Duration(seconds: 5),
          () => Navigator.pop(context),
    );

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            top: 50,
            left: 20,
            child: Row(
              children: [
                const CircleAvatar(),
                const SizedBox(width: 10),
                Text(
                  userName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}