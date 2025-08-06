import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminUpload extends StatefulWidget {
  const AdminUpload({super.key});

  @override
  State<AdminUpload> createState() => _AdminUploadState();
}

class _AdminUploadState extends State<AdminUpload> {
  @override
void initState() {
  super.initState();
  deleteOldWords(); // 🧹 Run cleanup when admin page opens
}

  // Controllers for input fields
  final _wordController = TextEditingController();
  final _tamilMeaning = TextEditingController();
  final _englishMeaning = TextEditingController();
  final _example = TextEditingController();
  final _day = TextEditingController();
  final _date = TextEditingController();

  final _topicDate = TextEditingController();
  final _topic = TextEditingController();

  final _storyTitle = TextEditingController();
  final _storyText = TextEditingController();
  final _storyDate = TextEditingController();

  // Firebase Upload Functions
  Future<void> uploadWord() async {
    await FirebaseFirestore.instance
        .collection("words")
        .doc(_date.text)
        .set({
      "date": _date.text,
      "day": _day.text,
      "word": _wordController.text,
      "tamil_meaning": _tamilMeaning.text,
      "english_meaning": _englishMeaning.text,
      "example": _example.text,
      "timestamp": FieldValue.serverTimestamp()
    });

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("✅ Word uploaded")));
  }

  Future<void> uploadTopic() async {
    await FirebaseFirestore.instance.collection("topics").add({
      "date": _topicDate.text,
      "topic": _topic.text
    });

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("✅ Topic uploaded")));
  }

  Future<void> uploadStory() async {
    await FirebaseFirestore.instance.collection("stories").add({
      "title": _storyTitle.text,
      "story": _storyText.text,
      "date": _storyDate.text,
      "timestamp": FieldValue.serverTimestamp()
    });

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("✅ Story uploaded")));
  }

  @override
  Future<void> deleteOldWords() async {
  final cutoff = DateTime.now().subtract(Duration(days: 7));

  final snapshot = await FirebaseFirestore.instance.collection('words').get();

  for (var doc in snapshot.docs) {
    DateTime wordDate = DateTime.tryParse(doc['date']) ?? DateTime.now();
    if (wordDate.isBefore(cutoff)) {
      await doc.reference.delete();
    }
  }
}

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("🔐 Admin Upload")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            Text("📘 Upload Word of the Day", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(controller: _date, decoration: InputDecoration(labelText: "Date (yyyy-MM-dd)")),
            TextField(controller: _day, decoration: InputDecoration(labelText: "Day")),
            TextField(controller: _wordController, decoration: InputDecoration(labelText: "Word")),
            TextField(controller: _englishMeaning, decoration: InputDecoration(labelText: "English Meaning")),
            TextField(controller: _tamilMeaning, decoration: InputDecoration(labelText: "Tamil Meaning")),
            TextField(controller: _example, decoration: InputDecoration(labelText: "Example Sentence")),
            ElevatedButton(onPressed: uploadWord, child: Text("Upload Word")),

            Divider(),

            Text("📅 Upload GearUp Topic", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(controller: _topicDate, decoration: InputDecoration(labelText: "Date (yyyy-MM-dd)")),
            TextField(controller: _topic, decoration: InputDecoration(labelText: "Topic")),
            ElevatedButton(onPressed: uploadTopic, child: Text("Upload Topic")),

            Divider(),

            Text("🌟 Upload Motivation Story", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(controller: _storyDate, decoration: InputDecoration(labelText: "Date (yyyy-MM-dd)")),
            TextField(controller: _storyTitle, decoration: InputDecoration(labelText: "Story Title")),
            TextField(controller: _storyText, decoration: InputDecoration(labelText: "Story Content")),
            ElevatedButton(onPressed: uploadStory, child: Text("Upload Story")),
          ],
        ),
      ),
    );
  }
}
