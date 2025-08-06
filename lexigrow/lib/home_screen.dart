import 'package:flutter/material.dart';
import 'word_of_day.dart';
import 'gearup_topics.dart';
import 'motivation_story.dart';
import 'admin_upload.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeScreen extends StatelessWidget {
  final String role;

  HomeScreen({required this.role});

  @override
  Widget build(BuildContext context) {
     final user = FirebaseAuth.instance.currentUser;
     final isAdmin = user?.email == "narmadha@gmail.com";
    return Scaffold(
      appBar: AppBar(title: Text('Welcome $role!')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WordOfDay())),
              child: Text('Word of the Day')),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GearUpTopics())),
              child: Text('GearUp Topics')),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MotivationStory())),
              child: Text('Motivational Story')),
            if (isAdmin)
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AdminUpload())),
              child: Text("🔐 Admin Upload"),
            ),  
          ],
        ),
      ),
    );
  }
}

