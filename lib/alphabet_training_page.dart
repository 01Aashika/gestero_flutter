import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:confetti/confetti.dart';
import 'package:url_launcher/url_launcher.dart';

class AlphabetTrainingPage extends StatefulWidget {
  final String letter;

  const AlphabetTrainingPage({
    super.key,
    required this.letter,
  });

  @override
  State<AlphabetTrainingPage> createState() => _AlphabetTrainingPageState();
}

class _AlphabetTrainingPageState extends State<AlphabetTrainingPage> {
  CameraController? _cameraController;
  late ConfettiController _confettiController;
  bool _isCameraReady = false;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
    _initCamera();
  }

  Future<void> _initCamera() async {
    final cameras = await availableCameras();
    final frontCamera = cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.front,
    );

    _cameraController =
        CameraController(frontCamera, ResolutionPreset.medium);
    await _cameraController!.initialize();

    if (mounted) {
      setState(() => _isCameraReady = true);
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  /// 🔍 TEMP CHECK LOGIC
  bool isCorrectGesture() {
    return DateTime.now().second % 2 == 0;
  }

  /// 🎉 SUCCESS
  void showSuccessPopup() {
    _confettiController.play();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Great Job 🎉"),
        content:
            Text("You showed the correct sign for '${widget.letter}'"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Next Letter"),
          )
        ],
      ),
    );
  }

  /// ❌ TRY AGAIN
  void showTryAgainPopup() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Try Again 🙂"),
        content:
            Text("That doesn’t look like '${widget.letter}'. Try again."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  void checkHandSign() {
    if (isCorrectGesture()) {
      showSuccessPopup();
    } else {
      showTryAgainPopup();
    }
  }

  /// 🚀 QUICK PRACTICE – SAME AS LiveDetectorPage
  Future<void> openQuickPractice() async {
    final Uri url =
        Uri.parse("https://hand-talk-hero.lovable.app");

    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception("Could not launch $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Practice '${widget.letter}'"),
        backgroundColor: Colors.deepPurple,
      ),
      body: !_isCameraReady
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                /// 📷 Camera Preview
                CameraPreview(_cameraController!),

                /// 🔥 QUICK PRACTICE CARD
                Positioned(
                  top: 20,
                  left: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Want to test yourself?",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: openQuickPractice,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            "Let’s do a quick practice 🚀",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                /// ✔ CHECK BUTTON
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: ElevatedButton(
                      onPressed: checkHandSign,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: const Text(
                        "Check",
                        style:
                            TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ),

                /// 🎉 CONFETTI
                Align(
                  alignment: Alignment.center,
                  child: ConfettiWidget(
                    confettiController: _confettiController,
                    blastDirectionality: BlastDirectionality.explosive,
                    colors: const [
                      Colors.purple,
                      Colors.pink,
                      Colors.deepPurple,
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
