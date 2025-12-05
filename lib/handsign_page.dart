import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HandsignPage extends StatefulWidget {
  const HandsignPage({super.key});

  @override
  State<HandsignPage> createState() => _HandsignPageState();
}

class _HandsignPageState extends State<HandsignPage> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(
        Uri.parse("https://sign.mt/?lang=en"),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Handsign Converter"),
        backgroundColor: Colors.purple,
      ),
      body: WebViewWidget(controller: controller),
    );
  }
}
