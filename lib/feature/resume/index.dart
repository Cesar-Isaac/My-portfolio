import 'package:flutter/material.dart';
import 'package:portfolio/feature/resume/widgets/AnimatedTimelineItem.dart';
import 'package:portfolio/feature/resume/widgets/experience_certificate_section.dart';
import 'package:portfolio/feature/resume/widgets/experience_section.dart';
import 'package:portfolio/feature/resume/widgets/section_title.dart';
import 'package:portfolio/feature/resume/widgets/technical_skills.dart';

import '../../core/style/style_repo.dart';
import 'data/data.dart';

class ResumePage extends StatelessWidget {
  const ResumePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: StyleRepo.grey,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: StyleRepo.white, width: 0.1),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Resume',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold,color: StyleRepo.white),
              ),

              const SizedBox(height: 12),

              const SectionTitle(
                icon: Icons.menu_book_rounded,
                title: 'Experience',
              ),
              const SizedBox(height: 24),

              ...List.generate(
                experiences.length,
                    (index) => AnimatedTimelineItem(
                  item: experiences[index],
                  index: index,
                ),
              ),

              const SizedBox(height: 48),

              const SectionTitle(
                icon: Icons.work_outline,
                title: 'Experience Certificate',
              ),
              const SizedBox(height: 24),

              ...List.generate(
                certificates.length,
                    (index) => AnimatedTimelineItem(
                  item: certificates[index],
                  index: index,
                ),
              ),
              const SizedBox(height: 24),

              TechnicalSkillsSection(
                skill: flutterTechnicalSkills,
              ),

            ],
          ),
        ),
      ),
    );
  }
}

