import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Import this

class NotificationReaderScreen extends StatefulWidget {
  const NotificationReaderScreen({super.key});

  @override
  State<NotificationReaderScreen> createState() =>
      _NotificationReaderScreenState();
}

class _NotificationReaderScreenState extends State<NotificationReaderScreen> {
  // Define the method channel
  static const MethodChannel _channel =
  MethodChannel('voice_notify/permissions');

  // Function to call the native code
  Future<void> _requestPermission() async {
    try {
      await _channel.invokeMethod('openNotificationSettings');
    } on PlatformException catch (e) {
      print("Failed to open settings: '${e.message}'.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Voice Notify'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // <-- This line is fixed
            children: [
              const Text(
                'Press the button below to open settings and grant notification access.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _requestPermission, // Call the function on press
                child: const Text('Open Notification Settings'),
              ),
            ],
          ),
        ),
      ),
    );
  }

}