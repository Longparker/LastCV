import 'package:flutter/material.dart';
import '../pages/projects_page.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: const Text("Projects"),
      subtitle: const Text("What I have built"),
      trailing: const Icon(Icons.arrow_forward),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProjectsPage()),
        );
      },
    );
  }
}