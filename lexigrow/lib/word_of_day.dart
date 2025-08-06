import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class WordOfDay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(title: Text("Word of the Day")),
      body: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance.collection("words").doc(today).get(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          var data = snapshot.data!.data() as Map<String, dynamic>;
          return Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("📅 ${data['date']} (${data['day']})", style: TextStyle(fontSize: 18)),
                SizedBox(height: 10),
                Text("🧠 Word: ${data['word']}", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text("🇬🇧 English: ${data['english_meaning']}"),
                Text("🇮🇳 Tamil: ${data['tamil_meaning']}"),
                Text("📝 Example: ${data['example']}"),
              ],
            ),
          );
        },
      ),
    );
  }
}
