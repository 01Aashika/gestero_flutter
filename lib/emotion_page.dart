import 'package:flutter/material.dart';
import 'tts_service.dart';
import 'emotion_video_page.dart';

class EmotionPage extends StatelessWidget {
  EmotionPage({super.key});

   // Emotion → Video path
  final Map<String, String> emotions = {
    "Happy": "assets/videos/happy.mp4",
    "Sad": "assets/videos/sad.mp4",
    "Angry": "assets/videos/angry.mp4",
    "Surprised": "assets/videos/surprised.mp4",
    "Joy": "assets/videos/joy.mp4",
  };

  // Emotion → Emoji icon
  final Map<String, String> emoji = {
    "Happy": "😊",
    "Sad": "😢",
    "Angry": "😡",
    "Surprised": "😮",
    "Joy": "😁",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Emotions"),
        backgroundColor: Colors.deepPurple,
      ),

      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,

        children: emotions.entries.map((entry) {
          final emotionName = entry.key;
          final video = entry.value;
          final icon = emoji[emotionName]!;

          return GestureDetector(
            onTap: () {
              TTSService.speak(emotionName);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EmotionVideoPage(
                    title: emotionName,
                    videoPath: video,
                  ),
                ),
              );
            },

            child: Container(
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                borderRadius: BorderRadius.circular(12),
              ),

              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(icon, style: const TextStyle(fontSize: 40)),
                    const SizedBox(height: 10),
                    Text(
                      emotionName,
                      style: const TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
