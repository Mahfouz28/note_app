import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:note_app/featuers/home/data/note_model.dart';
import 'package:note_app/my_app.dart';

void main() {
  Hive.initFlutter();
  runApp(MyApp());
  Hive.registerAdapter(NoteModelAdapter());
}
