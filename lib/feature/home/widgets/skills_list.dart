import 'package:flutter/material.dart';

import '../../../core/widgets/image.dart';

class SkillsHorizontalList extends StatelessWidget {
  const SkillsHorizontalList({super.key});

  static const List<String> _skills = [
    'assets/images/andriodStudio.jpg',
    'assets/images/bloc.jpg',
   'assets/images/cubit.jpg',
    'assets/images/dart.jpg',
    'assets/images/dio.jpg',
    'assets/images/flutter.jpg',
    'assets/images/getStorage.jpg',
    'assets/images/getx.jpg',
    'assets/images/git.jpg',
    'assets/images/gitHub.jpg',
    'assets/images/layoutBuilder.jpg',
    'assets/images/mediaQuery.jpg',
   'assets/images/models.jpg',
    'assets/images/oop.jpg',
   'assets/images/postman.jpg',
    'assets/images/problemSolving.jpg',
    'assets/images/responsiveDesign.jpg',
   'assets/images/rest.jpg',
    'assets/images/sharedprefernce.jpg',
   'assets/images/sqllite.jpg',
    'assets/images/vsCode.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _skills.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: AppImage(
              path: _skills[index],
              type: ImageType.Asset,

            )
          );
        },
      ),
    );
  }
}
