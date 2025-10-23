import 'package:flutter/material.dart';
import 'screens/notification_reader_screen.dart';

void main() {
  runApp(const VoiceNotifyApp());
}

class VoiceNotifyApp extends StatelessWidget {
  const VoiceNotifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VoiceNotify',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: const NotificationReaderScreen(),
    );
  }
}
