import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MotivationStory extends StatelessWidget {
  const MotivationStory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("🌟 Motivational Stories")),
      body: FutureBuilder<QuerySnapshot>(
        future: FirebaseFirestore.instance
            .collection("stories")
            .orderBy("timestamp", descending: true)
            .limit(10)
            .get(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

          final stories = snapshot.data!.docs;

          return ListView.builder(
            itemCount: stories.length,
            itemBuilder: (context, index) {
              var data = stories[index].data() as Map<String, dynamic>;
              return Card(
                margin: EdgeInsets.all(10),
                color: Colors.orange.shade50,
                elevation: 4,
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data['title'] ?? "Untitled", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 5),
                      Text(data['story'] ?? "", style: TextStyle(fontSize: 16)),
                      SizedBox(height: 5),
                      Text("📅 ${data['date']}", style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
