import 'package:flutter/material.dart';
import 'sections/theme.dart';
import 'pages/about_page.dart';
import 'pages/skills_page.dart';
import 'pages/projects_page.dart';
import 'pages/contact_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Portfolio")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            sectionButton(
              context,
              "About Me",
              Icons.person,
              const AboutPage(),
            ),
            sectionButton(
              context,
              "Skills",
              Icons.code,
              const SkillsPage(),
            ),
            sectionButton(
              context,
              "Projects",
              Icons.work,
              const ProjectsPage(),
            ),
            sectionButton(
              context,
              "Contact",
              Icons.mail,
              const ContactPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionButton(
    BuildContext context,
    String title,
    IconData icon,
    Widget page,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      width: double.infinity,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.darkGreen,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        icon: Icon(icon, color: AppTheme.mustard),
        label: Text(
          title,
          style: const TextStyle(fontSize: 18, color: Colors.white),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }
}