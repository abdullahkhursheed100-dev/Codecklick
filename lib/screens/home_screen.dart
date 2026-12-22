import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SpeechToText speech = SpeechToText();
  final FlutterTts tts = FlutterTts();
  String heardText = 'Tap mic and speak';

  Future<void> listen() async {
    bool available = await speech.initialize();
    if (available) {
      speech.listen(onResult: (result) {
        setState(() => heardText = result.recognizedWords);
        handleCommand(result.recognizedWords.toLowerCase());
      });
    }
  }

  Future<void> handleCommand(String cmd) async {
    if (cmd.contains('whatsapp')) {
      await tts.speak('Opening WhatsApp');
      await launchUrl(Uri.parse('https://wa.me/'));
    } else if (cmd.contains('sexual') || cmd.contains('porn') || cmd.contains('sex')) {
      await tts.speak('This question is not relevant');
    } else {
      await tts.speak('This is your relevant question, I am working on it');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Ira'),
        actions: [
          PopupMenuButton<String>(
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'facilities', child: Text('Facilities - Voice Control, WhatsApp, Safety Filter')),
              PopupMenuItem(value: 'about', child: Text('About Ira')),
            ],
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.cyanAccent, width: 3),
              ),
              child: const Center(
                child: Text('Ira', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(heardText, textAlign: TextAlign.center),
            ),
            IconButton(
              iconSize: 70,
              icon: const Icon(Icons.mic, color: Colors.cyanAccent),
              onPressed: listen,
            ),
          ],
        ),
      ),
    );
  }
}
