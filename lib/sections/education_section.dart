import 'package:flutter/material.dart';
import '../sections/theme.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  void _showEducationDetails(BuildContext context) {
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
                  // Header with close button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Education",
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

                  // Formal certificate-style container
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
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
                        // Timeline entries (like your screenshot)
                        _buildEducationEntry(
                          period: "2010 - 2016",
                          school: "HUN SEN BEK ANLUNG Primary School",
                          description: "Primary School ",
                          icon: Icons.home,
                        ),
                        _buildEducationEntry(
                          period: "2016 - 2020",
                          school: "HUN SEN ARAK TNOAT high School",
                          description: "Secondary School ",
                          icon: Icons.home,
                        ),
                        const SizedBox(height: 24),

                        _buildEducationEntry(
                          period: "2020 - 2021",
                          school: "Preah sihanouk high School",
                          description: "High School",
                          icon: Icons.school,
                        ),
                         _buildEducationEntry(
                          period: "2022 - 2022",
                          school: "HUN SEN KAMPONCHAM high School",
                          description: "High School",
                          icon: Icons.school,
                        ),
                        const SizedBox(height: 24),

                        _buildEducationEntry(
                          period: "2022 - Present",
                          school: "Institute of Technology of Cambodia",
                          description: "Telecommunications & Networks Engineering\n(Fourth-year student)",
                          icon: Icons.computer,
                          isCurrent: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Short bio summary (matches your text)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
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
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Current Status",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.accentColor,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          "I am a fourth-year student at the Institute of Technology of Cambodia (ITC), major in Telecommunications and Networks Engineering (GTR). "
                          "I have a strong interest in learning about technology innovations and I am eager to put my knowledge into real-world scenarios.\n\n"
                          "Throughout my studies, I have gained hands-on experience with microcontrollers (Arduino), basic IoT systems (ESP32), and software development (Flutter). "
                          "I particularly enjoy working on robotic projects, as they allow me to be creative and solve problems effectively.\n\n"
                          "I am enthusiastic about learning new things and taking on challenges that will help me to grow both personally and professionally.",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                            height: 1.6,
                          ),
                        ),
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

  Widget _buildEducationEntry({
    required String period,
    required String school,
    required String description,
    required IconData icon,
    bool isCurrent = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCurrent ? AppTheme.accentColor.withOpacity(0.15) : Colors.teal.withOpacity(0.1),
                border: Border.all(
                  color: isCurrent ? AppTheme.accentColor : Colors.teal,
                  width: 2,
                ),
              ),
              child: Icon(
                icon,
                color: isCurrent ? AppTheme.accentColor : Colors.teal,
                size: 24,
              ),
            ),
            if (!isCurrent)
              Container(
                width: 2,
                height: 60,
                color: Colors.teal.withOpacity(0.4),
                margin: const EdgeInsets.symmetric(vertical: 4),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                period,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isCurrent ? AppTheme.accentColor : Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                school,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showEducationDetails(context),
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
                Icons.school,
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
                    "Education",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "My academic background",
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