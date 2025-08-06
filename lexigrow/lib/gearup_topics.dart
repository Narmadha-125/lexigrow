import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GearUpTopics extends StatelessWidget {
  const GearUpTopics({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("📚 GearUp Topics")),
      body: FutureBuilder<QuerySnapshot>(
        future: FirebaseFirestore.instance
            .collection("topics")
            .orderBy("date")
            .limit(7)
            .get(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

          final topics = snapshot.data!.docs;

          return ListView.builder(
            itemCount: topics.length,
            itemBuilder: (context, index) {
              var data = topics[index].data() as Map<String, dynamic>;
              return ListTile(
                leading: Icon(Icons.star, color: Colors.blue),
                title: Text(data['topic'], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                subtitle: Text("📅 ${data['date']}"),
              );
            },
          );
        },
      ),
    );
  }
}
