import 'package:flutter/material.dart';
import '../sections/theme.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  void _showSkillsDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.92,
          minChildSize: 0.6,
          maxChildSize: 0.98,
          expand: false,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Skills",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.black54, size: 28),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Main content container (certificate style)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300, width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Logos header (ITC + Ministry)
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     Image.asset('assets/itc_logo.png', height: 60),
                        //     const SizedBox(width: 16),
                        //     Image.asset('assets/moeys_logo.png', height: 60),
                        //   ],
                        // ),
                        const SizedBox(height: 20),

                        // Khmer title
                        const Text(
                          "ជំនាញបច្ចេកទេស និងជំនាញទន់",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),

                        // English title
                        const Text(
                          "TECHNICAL & SOFT SKILLS",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),

                        // ────────────────────────────────
                        // Technical Skills (with logos)
                        // ────────────────────────────────
                        const Text(
                          "Technical Skills",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 16),

                        _buildSkillItem(
                          logoPath: 'assets/C/C++.jpg',
                          skillName: "C / C++",
                          description: "Embedded programming & robotics control",
                        ),
                        const SizedBox(height: 20),

                        _buildSkillItem(
                          logoPath: 'assets/Python.jpg',
                          skillName: "Python",
                          description: "Scripting, data analysis & automation",
                        ),
                        const SizedBox(height: 20),

                        _buildSkillItem(
                          logoPath: 'assets/Micro.jpg',
                          skillName: "Microcontroller (Arduino / ESP32)",
                          description: "Hardware interfacing, IoT & sensor projects",
                        ),
                        const SizedBox(height: 20),

                        _buildSkillItem(
                          logoPath: 'assets/Solidworks.jpg',
                          skillName: "CAD Software (SolidWorks)",
                          description: "3D modeling & mechanical design",
                        ),
                        const SizedBox(height: 20),

                        _buildSkillItem(
                          logoPath: 'assets/3DPrint.jpg',
                          skillName: "3D Printing",
                          description: "Prototyping & fabrication using slicer software",
                        ),

                        const SizedBox(height: 40),
                         _buildSkillItem(
                          logoPath: 'assets/ROS.jpg',
                          skillName: "ROS",
                          description: "Robot Operating System for robotics development",
                        ),

                        // ────────────────────────────────
                        // Soft Skills (icon bullets)
                        // ────────────────────────────────
                        const Text(
                          "Soft Skills",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 16),

                        _buildSoftSkillBullet("Communication", Icons.chat),
                        _buildSoftSkillBullet("Teamwork & Collaboration", Icons.group),
                        _buildSoftSkillBullet("Problem Solving", Icons.psychology),
                        _buildSoftSkillBullet("Adaptability & Learning Agility", Icons.swap_horiz),
                        _buildSoftSkillBullet("Time Management", Icons.schedule),
                        _buildSoftSkillBullet("Creativity & Innovation", Icons.lightbulb),
                        _buildSoftSkillBullet("Attention to Detail", Icons.visibility),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSkillItem({
    required String logoPath,
    required String skillName,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            logoPath,
            width: 50,
            height: 50,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                skillName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.accentColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSoftSkillBullet(String skill, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: AppTheme.accentColor,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              skill,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showSkillsDetails(context),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.accentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.code,
                color: AppTheme.accentColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Skills",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Technical & Soft Skills",
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 50,
                    height: 2,
                    color: AppTheme.accentColor,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}