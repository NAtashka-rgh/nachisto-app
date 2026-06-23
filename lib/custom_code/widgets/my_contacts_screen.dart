// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class MyContactsScreen extends StatelessWidget {
  const MyContactsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Контакты помощи'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              'Если тебе тяжело, ты чувствуешь кризис или угрозу срыва — помни, что ты не один. Пожалуйста, обратись за поддержкой.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.red.shade50,
            child: const ListTile(
              leading: Icon(Icons.phone_in_talk, color: Colors.red, size: 30),
              title: Text('Горячая линия поддержки',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('+7 (XXX) XXX-XX-XX\nКруглосуточно, бесплатно'),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: const ListTile(
              leading: Icon(Icons.language, color: Colors.blue, size: 30),
              title: Text('Официальный сайт NA',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle:
                  Text('Расписание живых и онлайн-собраний в твоем городе'),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: const ListTile(
              leading: Icon(Icons.chat, color: Colors.green, size: 30),
              title: Text('Группа взаимопомощи в Telegram',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('@na_support_chat'),
            ),
          ),
        ],
      ),
    );
  }
}
