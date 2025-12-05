import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class EmotionVideoPage extends StatefulWidget {
  final String title;
  final String videoPath;

  const EmotionVideoPage({
    super.key,
    required this.title,
    required this.videoPath,
  });

  @override
  State<EmotionVideoPage> createState() => _EmotionVideoPageState();
}

class _EmotionVideoPageState extends State<EmotionVideoPage> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoPath)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: _controller.value.isInitialized
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}
