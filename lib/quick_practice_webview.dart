import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class QuickPracticeWebView extends StatefulWidget {
  const QuickPracticeWebView({super.key});

  @override
  State<QuickPracticeWebView> createState() => _QuickPracticeWebViewState();
}

class _QuickPracticeWebViewState extends State<QuickPracticeWebView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(
        Uri.parse("https://signconverter.com/ai-sign-language-translator/"),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quick Practice"),
        backgroundColor: Colors.deepPurple,
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
