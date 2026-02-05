import 'package:flutter/material.dart';
import '../sections/theme.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  void _showExperienceDetails(BuildContext context) {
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Experience",
                        style: TextStyle(
                          fontSize: 26,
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

                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/DClab.jpg', 
                      fit: BoxFit.contain,
                      width: double.infinity,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Internship title & details
                  const Text(
                    "Robotics Internship – Dribbling Mechanism Development",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.accentColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Dynamic and Control Laboratory (DCLab)\n"
                    "Institute of Technology of Cambodia (ITC)",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Duration: 3 months | Academic Year: 2024-2025",
                    style: TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                  const Text(
                    "Advisor: Prof. TANG Sobun",
                    style: TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    "Overview",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "During my 3-month internship at DCLab, I contributed to real robotics projects for the ABU Robocon competition (Robot Basketball theme). My main responsibility was designing, prototyping and iterating a dribbling mechanism using pneumatics, motors, solenoids and timing-based control strategies.",
                    style: TextStyle(fontSize: 15, color: Colors.black87, height: 1.5),
                  ),
                  const SizedBox(height: 28),

                  const Text(
                    "Key Achievements & Contributions",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildBullet("Designed and prototyped multiple versions of the dribbling mechanism, greatly improving ball control reliability"),
                  _buildBullet("Developed an integrated pneumatic system with solenoid timing and motor assistance for precise ball handling"),
                  _buildBullet("Created and tested timing-based control logic that performed well in dynamic competition scenarios"),
                  _buildBullet("Participated in team integration, debugging and performance testing — helping advance the robot toward competition readiness"),
                  _buildBullet("Acquired strong practical experience in robotics prototyping, mechanism design, pneumatics and team engineering"),

                  const SizedBox(height: 32),

                  // ───────────────────────────────────────
                  // Current Involvement – ITC02 Robocon Team
                  // ───────────────────────────────────────
                  const Text(
                    "Current Involvement – ITC02 Robocon Team",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Active member of ITC02 — the official Robocon team representing the Institute of Technology of Cambodia.",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildBullet("Contributing to ongoing robot design, mechanism development and preparation for national & international ABU Robocon events"),
                  _buildBullet("Part of the team that represented Cambodia internationally and earned the Best Engineering Award at ABU Robocon 2025 in Mongolia"),
                  _buildBullet("Collaborating on advanced control systems, mechanical innovations and competition strategy"),

                  const SizedBox(height: 32),

                  // ────────────────────────────────
                  // Achievements Highlights (pictures)
                  // ────────────────────────────────
                  const Text(
                    "Achievements Highlights",
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.accentColor,
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildAchievementImage(
                    'assets/ohh.jpg',
                    "TEAM ITC02 ",
                  ),
                  const SizedBox(height: 24),

                  _buildAchievementImage(
                    'assets/Robocon2025.jpg',
                    "TEAM ITC02 represent CAMBODIA at ABU Robocon 2025 in Ulaanbaatar, Mongolia",
                  ),
                  const SizedBox(height: 24),

                  // _buildAchievementImage(
                  //   'assets/achievement3.jpg',
                  //   "Best Engineering Award – ABU Robocon 2025",
                  // ),
                  // const SizedBox(height: 24),

                  // _buildAchievementImage(
                  //   'assets/achievement4.jpg',
                  //   "Robotics Project & Competition Recognition",
                  // ),

                  const SizedBox(height: 40),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "• ",
            style: TextStyle(
              color: AppTheme.accentColor,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15, color: Colors.black87, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementImage(String path, String caption) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            path,
            fit: BoxFit.contain,
            width: double.infinity,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          caption,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black54,
            fontStyle: FontStyle.italic,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showExperienceDetails(context),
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
                Icons.work,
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
                    "Experience",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Robotics internship & active ITC02 Robocon member",
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                    ),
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