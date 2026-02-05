import 'package:flutter/material.dart';
// ignore: unused_import
import '../detail_page.dart';
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DetailPage(
      title: "About Me",
      content:
          "I am a Flutter developer focusing on mobile and web applications.",
    );
  }
}
class DetailPage extends StatelessWidget {
  final String title;
  final String content;

  const DetailPage({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(content, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}