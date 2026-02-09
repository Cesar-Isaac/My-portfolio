import 'package:flutter/material.dart';
import 'package:portfolio/core/style/style_repo.dart';

import '../model/skills.dart';

class TechnicalSkillsSection extends StatelessWidget {
  final SkillModel skill;

  const TechnicalSkillsSection({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            skill.title,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold,color: StyleRepo.white),
          ),
          const SizedBox(height: 16),
          ...List.generate(
            skill.points.length,
                (index) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  ',
                      style: TextStyle(fontWeight: FontWeight.bold,color: StyleRepo.blueAmber,fontSize: 30)),
                  Expanded(
                    child: Text(
                      skill.points[index],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: StyleRepo.softGrey),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
