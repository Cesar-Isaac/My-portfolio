import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/style/style_repo.dart';
import '../models/PortfolioProject.dart';

class PortfolioCard extends StatelessWidget {
  final PortfolioProject project;

  const PortfolioCard({super.key, required this.project});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      child: ListView(
        shrinkWrap: true,
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              project.imagePath,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            project.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            project.subtitle,
            style: const TextStyle(
              color: Colors.cyanAccent,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            project.description,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 14),

          // -------- Row of Buttons --------
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Download Button
              if (project.downloadUrl != null)
                TextButton.icon(
                  onPressed: () => _launchUrl(project.downloadUrl!),
                  icon: Icon(
                    Icons.download_rounded,
                    size: 18,
                    color: StyleRepo.softGrey,
                  ),
                  label: const Text('Download'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.cyanAccent,
                  ),
                ),

              const SizedBox(width: 8),

              // GitHub Button
              if (project.githubUrl != null)
                TextButton.icon(
                  onPressed: () => _launchUrl(project.githubUrl!),
                  icon: const Icon(
                    Icons.code_rounded,
                    size: 18,
                    color: Colors.white,
                  ),
                  label: const Text('View on GitHub'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.cyanAccent,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
