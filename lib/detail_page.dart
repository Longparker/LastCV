//import 'package:cvv/sections/theme.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import '../sections/theme.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Me'),
        backgroundColor: AppTheme.primaryDark,
      ),
      backgroundColor: AppTheme.primaryDark,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "I love design and anything related to art.",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "I approach problems in a rational and pragmatic way and seek the simplest and most functional solutions possible.",
                      style: AppTheme.bodyText,
                    ),
                    const SizedBox(height: 24),
                    const Divider(),
                    const SizedBox(height: 24),
                    const Text(
                      "Traits",
                      style: AppTheme.categoryTitle,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        '#Creativity',
                        '#Communication',
                        '#Detail-oriented',
                        '#Adaptability',
                      ].map((trait) => Chip(
                        label: Text(trait),
                        backgroundColor: AppTheme.accentColor.withOpacity(0.1),
                        labelStyle: const TextStyle(color: AppTheme.accentColor),
                      )).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Hobbies & Interests",
                      style: AppTheme.categoryTitle,
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        _buildHobbyCard('Classical Funky/\nGypsy Jazz', Icons.music_note),
                        _buildHobbyCard('Crochet Knitting', Icons.brush),
                        _buildHobbyCard('Digital Art\nMiniature Craft', Icons.palette),
                        _buildHobbyCard('Cat, cat and cat', Icons.pets),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHobbyCard(String hobby, IconData icon) {
    return Card(
      color: AppTheme.secondaryDark,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 32, color: AppTheme.accentColor),
            const SizedBox(height: 8),
            Text(
              hobby,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}