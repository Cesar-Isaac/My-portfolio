import 'package:flutter/material.dart';

import '../../../core/style/style_repo.dart';

class SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;

  const SectionTitle({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: StyleRepo.blueAmber, size: 26),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: StyleRepo.white,
          ),
        ),
      ],
    );
  }
}
