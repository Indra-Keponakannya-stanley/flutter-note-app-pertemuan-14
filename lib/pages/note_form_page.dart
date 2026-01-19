import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../db/note_db.dart';
import '../models/note.dart';


class NoteFormPage extends StatelessWidget {
final titleCtrl = TextEditingController();
final contentCtrl = TextEditingController();

  NoteFormPage({super.key});


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Add Note')),
body: Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Title')),
TextField(controller: contentCtrl, decoration: const InputDecoration(labelText: 'Content')),
const SizedBox(height: 20),
ElevatedButton(
onPressed: () async {
final note = Note(
title: titleCtrl.text,
content: contentCtrl.text,
date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
);
await NoteDatabase.instance.create(note);
// ignore: use_build_context_synchronously
Navigator.pop(context);
},
child: const Text('Save'),
)
],
),
),
);
}
}