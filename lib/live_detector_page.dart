import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LiveDetectorPage extends StatelessWidget {
  LiveDetectorPage({super.key});

  // ⭐ Your website link
  final Uri liveDetectURL =
      Uri.parse("https://asl-tale-teller.lovable.app");

  Future<void> openLiveWebsite() async {
    if (!await launchUrl(
      liveDetectURL,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception("Could not launch $liveDetectURL");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Detection"),
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: openLiveWebsite,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          child: const Text(
            "Open Live Detection Website",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    );
  }
}
