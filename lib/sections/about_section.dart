import 'package:flutter/material.dart';
import '../sections/theme.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  void _showAboutDetails(BuildContext context) {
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
                        "About Me",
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
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Image.asset(
                            //   'assets/itc_logo.png', // ← change to your logo
                            //   height: 60,
                            // ),
                            // const SizedBox(width: 16),
                            // Image.asset(
                            //   'assets/moeys_logo.png', // ← change to your logo
                            //   height: 60,
                            // ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // Khmer title
                        Text(
                          "ព័ត៌មានផ្ទាល់ខ្លួន",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 8),

                        // English title
                        Text(
                          "PERSONAL INFORMATION",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 32),

                        // Bio - Khmer version first
                        Text(
                          "ខ្ញុំឈ្មោះ NHEY Menglong ជាសិស្សឆ្នាំទី៤ នៅវិទ្យាស្ថានបច្ចេកវិទ្យាកម្ពុជា (ITC) ជំនាញវិស្វកម្មទូរគមនាគមន៍ និងបណ្តាញ (GTR)។\n\n"
                          "ខ្ញុំមានចំណាប់អារម្មណ៍ខ្លាំងក្នុងការសិក្សាពីការច្នៃប្រឌិតបច្ចេកវិទ្យា និងចង់ដាក់ចំណេះដឹងរបស់ខ្ញុំទៅក្នុងស្ថានភាពជាក់ស្តែង។\n\n"
                          "តាមរយៈការសិក្សា ខ្ញុំបានទទួលបទពិសោធន៍ជាក់ស្តែងជាមួយ microcontroller (Arduino), ប្រព័ន្ធ IoT មូលដ្ឋាន (ESP32) និងការអភិវឌ្ឍន៍កម្មវិធី (Flutter)។ "
                          "ខ្ញុំជាពិសេសចូលចិត្តធ្វើគម្រោងទាក់ទងនឹងកម្មវិធី ព្រោះវាអនុញ្ញាតឱ្យខ្ញុំមានភាពច្នៃប្រឌិត និងដោះស្រាយបញ្ហាប្រកបដោយប្រសិទ្ធភាព។\n\n"
                          "ខ្ញុំមានភាពរីករាយក្នុងការរៀនសូត្រទៅលើផ្នែក​រូបូត និងទទួលយកបញ្ហាប្រឈមដែលជួយឱ្យខ្ញុំរីកចម្រើនទាំងផ្ទាល់ខ្លួន និងអាជីព។",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                            height: 1.6,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 32),

                        // English version
                        Text(
                          "I am a fourth-year student at the Institute of Technology of Cambodia (ITC), major in Telecommunications and Networks Engineering (GTR). "
                          "I have a strong interest in learning about technology innovations and I am eager to put my knowledge into real-world scenarios.\n\n"
                          "Throughout my studies, I have gained hands-on experience with microcontrollers (Arduino), basic IoT systems (ESP32), and software development (Flutter). "
                          "I particularly enjoy working on software-related projects, as they allow me to be creative and solve problems effectively.\n\n"
                          "I am enthusiastic about learning new things​ about robot and taking on challenges that will help me to grow both personally and professionally.",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                            height: 1.6,
                          ),
                          textAlign: TextAlign.center,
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

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showAboutDetails(context),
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
                Icons.person,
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
                    "About Me",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Learn more about who I am",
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