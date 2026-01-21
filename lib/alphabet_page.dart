import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'alphabet_training_page.dart';

class AlphabetPage extends StatelessWidget {
  AlphabetPage({Key? key}) : super(key: key);

  final FlutterTts tts = FlutterTts();

  final List<String> letters = [
    "A","B","C","D","E","F","G","H","I","J","K","L","M",
    "N","O","P","Q","R","S","T","U","V","W","X","Y","Z"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9EAF3),
      appBar: AppBar(
        title: const Text("Learn Alphabets A–Z"),
        backgroundColor: Colors.deepPurple,
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.85,
        ),
        itemCount: letters.length,
        itemBuilder: (context, index) {
          final letter = letters[index];
          return _alphabetCard(context, letter);
        },
      ),
    );
  }

  Widget _alphabetCard(BuildContext context, String letter) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () async {
        await tts.speak(letter);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AlphabetTrainingPage(letter: letter),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(2, 4),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Image.asset(
                  "assets/alphabets/$letter.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              letter,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
