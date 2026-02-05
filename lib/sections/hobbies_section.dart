import 'package:flutter/material.dart';
import '../sections/theme.dart';

class HobbiesSection extends StatelessWidget {
  const HobbiesSection({super.key});

  void _showHobbiesDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.9,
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
                        "Hobbies & Interests",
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

                  // Certificate-style container
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300, width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          // ignore: deprecated_member_use
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Header logos (same as your internship document)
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
                          "ចំណង់ចំណូលចិត្ត និងសកម្មភាពក្រៅម៉ោង",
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
                          "HOBBIES & INTERESTS",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),

                        // Hobbies list with icons
                        _buildHobbyItem(
                          icon: Icons.sports_tennis,
                          hobbyKh: "លេងកីឡា (ជាពិសេស ការវាយសី)",
                          hobbyEn: "Playing sports (especially badminton)",
                        ),
                        const SizedBox(height: 16),

                        _buildHobbyItem(
                          icon: Icons.people,
                          hobbyKh: "ដើរលេងជាមួយមិត្តភក្តិ និងសង្គម",
                          hobbyEn: "Hanging out with friends & socializing",
                        ),
                        const SizedBox(height: 16),

                        _buildHobbyItem(
                          icon: Icons.menu_book,
                          hobbyKh: "អានសៀវភៅ និងឯកសារស្រាវជ្រាវ",
                          hobbyEn: "Reading books & research materials",
                        ),
                        const SizedBox(height: 16),

                        _buildHobbyItem(
                          icon: Icons.memory,
                          hobbyKh: "សាងសង់រ៉ូបូត និងធ្វើគម្រោងអេឡិចត្រូនិក",
                          hobbyEn: "Building robots & electronics projects",
                        ),
                        const SizedBox(height: 16),

                        _buildHobbyItem(
                          icon: Icons.explore,
                          hobbyKh: "ស្វែងរក និងសាកល្បងរឿងថ្មីៗ",
                          hobbyEn: "Exploring & discovering new things",
                        ),
                        const SizedBox(height: 16),

                        _buildHobbyItem(
                          icon: Icons.print,
                          hobbyKh: "បោះពុម្ព 3D និងធ្វើគំរូគំរូ",
                          hobbyEn: "3D printing & prototyping",
                        ),
                        const SizedBox(height: 16),

                        _buildHobbyItem(
                          icon: Icons.flight_takeoff,
                          hobbyKh: "ធ្វើដំណើរ និងទស្សនាកន្លែងថ្មីៗ",
                          hobbyEn: "Travelling & exploring new places",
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

  Widget _buildHobbyItem({
    required IconData icon,
    required String hobbyKh,
    required String hobbyEn,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: AppTheme.accentColor,
          size: 32,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                hobbyKh,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                hobbyEn,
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
      onTap: () => _showHobbiesDetails(context),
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
                Icons.favorite,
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
                    "Hobbies & Interests",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "What I love doing",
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