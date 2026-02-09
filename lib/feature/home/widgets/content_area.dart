import 'package:flutter/material.dart';
import 'package:portfolio/core/style/style_repo.dart';
import 'package:portfolio/feature/home/widgets/responsive_cards.dart';
import 'package:portfolio/feature/home/widgets/skills_list.dart';

class ContentArea extends StatelessWidget {
  const ContentArea({super.key});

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
      child: Container(
        decoration: BoxDecoration(
          color: StyleRepo.grey,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: StyleRepo.white, width: 0.1),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ListView(
            children: [
              /// ---------------- About Me ----------------
              Text(
                'About Me',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: StyleRepo.white,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'I am a Junior Flutter Developer with a strong foundation in Dart and cross-platform mobile application development. I specialize in building responsive user interfaces, integrating RESTful APIs, and applying state management solutions such as GetX and Bloc/Cubit. I am passionate about delivering performant and scalable applications using clean architecture principles and modern UI/UX design. I have experience working in Agile environments, including Scrum, and possess a solid understanding of version control with Git and continuous integration practices. I have completed multiple academic and personal projects and actively contribute to GitHub. I am eager to grow within a collaborative development team and continuously embrace new technologies.',
                style: TextStyle(
                  color: StyleRepo.white,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 36),

              /// ---------------- What I'm Doing ----------------
              Text(
                "What I'm Doing",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: StyleRepo.white,
                ),
              ),

              const SizedBox(height: 16),


              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 16 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: const ResponsiveCards(),
              ),

              const SizedBox(height: 32),

              /// ---------------- Skills ----------------
              Text(
                "Skills",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: StyleRepo.white,
                ),
              ),
              const SizedBox(height: 16),


              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 12 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: SkillsHorizontalList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
