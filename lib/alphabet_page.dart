import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'alphabet_training_page.dart';   // ⭐ Import training page

class AlphabetPage extends StatelessWidget {
  AlphabetPage({super.key});

  final FlutterTts tts = FlutterTts();

  final List<String> letters = [
    "A","B","C","D","E","F","G","H","I","J","K","L","M",
    "N","O","P","Q","R","S","T","U","V","W","X","Y","Z"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Learn Alphabets A–Z"),
        backgroundColor: Colors.deepPurple,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: 0.85,
        ),
        itemCount: letters.length,
        itemBuilder: (context, index) {
          final letter = letters[index];
          return alphabetCard(context, letter);  // ⭐ Pass context
        },
      ),
    );
  }

  Widget alphabetCard(BuildContext context, String letter) {
    return GestureDetector(
      onTap: () {
        tts.speak(letter);

        // ⭐ Navigate to training page
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AlphabetTrainingPage(letter: letter),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.deepPurple.shade100,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(2, 4),
            )
          ]
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  "assets/alphabets/$letter.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              letter,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
