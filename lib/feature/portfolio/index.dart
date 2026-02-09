import 'package:flutter/material.dart';
import 'package:portfolio/feature/portfolio/widgets/card.dart';

import '../../core/style/style_repo.dart';
import 'data/data.dart';

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = width > 1000 ? 2 : 1;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: StyleRepo.grey,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: StyleRepo.white, width: 0.1),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
          child: ListView(
            children: [
              const Text(
                'Portfolio',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'All the projects listed below were developed during my professional and training experience.',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 32),
              GridView.builder(
                itemCount: projects.length,
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 24,
                  mainAxisSpacing: 24,
                  childAspectRatio: 1.2,
                ),
                itemBuilder: (context, index) {

                  final delay = index * 100;

                  return TweenAnimationBuilder<double>(
                    tween: Tween(begin: 50, end: 0),
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value == 0 ? 1 : (1 - value / 50),
                        child: Transform.translate(
                          offset: Offset(0, value),
                          child: child,
                        ),
                      );
                    },
                    child: PortfolioCard(project: projects[index]),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
