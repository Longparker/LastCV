import 'package:flutter/material.dart';
import '../sections/theme.dart';
import 'package:url_launcher/url_launcher.dart'; // ← add this

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  // Helper to launch URL safely
  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication, // opens in browser/app
      );
    } else {
      // Optional: show error snackbar
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Could not launch $urlString')),
      // );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 80,
            backgroundColor: AppTheme.accentColor,
            backgroundImage: AssetImage('assets/longsmos.jpg'),
          ),
          const SizedBox(height: 32),
          Text(
            "Hello, I'm MengLong!",
            style: AppTheme.theme.textTheme.displayMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              "I am a telecommunications engineering student passionate about technology, Robotics, and programming.",
              style: AppTheme.bodyText,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              _buildSocialButton(
                'Facebook',
                'https://www.facebook.com/share/1FVundBmGn/', // ← replace with real profile link
                Icons.facebook,
              ),
              _buildSocialButton(
                'Instagram',
                'https://www.instagram.com/long_lon3g?igsh=MTd6ZXhjMGIyb3R4NA==', // ← correct format
                Icons.camera_alt,
              ),
              _buildSocialButton(
                'GitHub',
                'https://github.com/Longparker',
                Icons.code, // better icon than business
              ),
              // Add more if needed, e.g. LinkedIn, Telegram, etc.
              // _buildSocialButton('LinkedIn', 'https://linkedin.com/in/yourname', Icons.link),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton(String platform, String url, IconData icon) {
    return OutlinedButton.icon(
      onPressed: () => _launchUrl(url), // ← now opens the link!
      icon: Icon(icon, size: 18, color: AppTheme.accentColor),
      label: Text(
        platform,
        style: const TextStyle(color: AppTheme.textPrimary),
      ),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: AppTheme.accentColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
    );
  }
}