import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';

class ASLQuizPage extends StatefulWidget {
  @override
  State<ASLQuizPage> createState() => _ASLQuizPageState();
}

class _ASLQuizPageState extends State<ASLQuizPage> {
  late ConfettiController _confettiController;

  final List<String> _options = ["H", "P", "J"];
  String _correctAnswer = "H";

  int correct = 0;
  int wrong = 0;
  int attempts = 0;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 1));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _checkAnswer(String selected) {
    setState(() {
      attempts++;
      if (selected == _correctAnswer) {
        correct++;
        _confettiController.play(); // 🎉 CONFETTI HERE
      } else {
        wrong++;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      _correctAnswer = _options[Random().nextInt(_options.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ASL Alphabet Quiz"),
        backgroundColor: Colors.pink,
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),

                /// 🖐 HAND IMAGE
                Image.asset(
                  "assets/alphabets/$_correctAnswer.png",
                  height: 120,
                ),

                const SizedBox(height: 30),

                /// OPTIONS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: _options.map((letter) {
                    return ElevatedButton(
                      onPressed: () => _checkAnswer(letter),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        side: const BorderSide(color: Colors.pink),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 16),
                      ),
                      child: Text(
                        letter,
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.pink,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: _nextQuestion,
                  child: const Text("NEXT"),
                ),

                const SizedBox(height: 30),

                /// SCORE BOARD
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _scoreBox("WRONG", wrong, Colors.red.shade200),
                    _scoreBox("CORRECT", correct, Colors.green.shade200),
                    _scoreBox("ATTEMPTS", attempts, Colors.purple.shade200),
                  ],
                ),
              ],
            ),
          ),

          /// 🎉 CONFETTI WIDGET
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                Colors.pink,
                Colors.purple,
                Colors.green,
                Colors.orange,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _scoreBox(String title, int value, Color color) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            value.toString(),
            style: const TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
