// ignore: depend_on_referenced_packages
//
import 'package:flutter/material.dart';
import '../sections/theme.dart';

import 'sections/hero_section.dart';
import 'sections/about_section.dart';
import 'sections/experience_section.dart';
import 'sections/education_section.dart';
import 'sections/skills_section.dart';
import 'sections/languages_section.dart';
import 'sections/hobbies_section.dart';
import 'sections/contact_section.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NHEY MENGLONG Portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatelessWidget {
  const PortfolioHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryDark,
      body: ListView(
        children: const [
          HeroSection(),
          SizedBox(height: 20),
          AboutSection(),
          ExperienceSection(),
          EducationSection(),
          SkillsSection(),
          LanguagesSection(),
          HobbiesSection(),
          ContactSection(),
          SizedBox(height: 40),
        ],
      ),
    );
  }
}