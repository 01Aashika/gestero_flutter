import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:confetti/confetti.dart';

class AlphabetTrainingPage extends StatefulWidget {
  final String letter;

  const AlphabetTrainingPage({super.key, required this.letter});

  @override
  State<AlphabetTrainingPage> createState() => _AlphabetTrainingPageState();
}

class _AlphabetTrainingPageState extends State<AlphabetTrainingPage> {
  late CameraController controller;
  late ConfettiController confetti;

  @override
  void initState() {
    super.initState();
    initCamera();
    confetti = ConfettiController(duration: const Duration(seconds: 2));
  }

  Future<void> initCamera() async {
    final cameras = await availableCameras();
    controller = CameraController(cameras[0], ResolutionPreset.medium);
    await controller.initialize();
    setState(() {});
  }

  /// 🎉 Trainer popup
  void showTrainerPopup() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🎀 Trainer Image
                Image.asset(
                  "assets/trainer/girl_trainer.png",
                  height: 140,
                ),

                const SizedBox(height: 15),

                const Text(
                  "Great Job! 🎉",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "You showed the correct hand sign for '${widget.letter}'!",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Next →"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// ✔ Check Button Logic
  void checkHandsign() {
    confetti.play();
    showTrainerPopup();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Show '${widget.letter}' Sign"),
        backgroundColor: Colors.deepPurple,
      ),

      body: controller.value.isInitialized
          ? Stack(
              children: [
                /// Camera View
                CameraPreview(controller),

                /// ✔ Check Button
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: checkHandsign,
                      child: const Text(
                        "Check",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ),

                /// Confetti
                Align(
                  alignment: Alignment.center,
                  child: ConfettiWidget(
                    confettiController: confetti,
                    blastDirectionality: BlastDirectionality.explosive,
                    colors: const [
                      Colors.purple,
                      Colors.pink,
                      Colors.deepPurple,
                    ],
                  ),
                ),
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
