import 'package:flutter/material.dart';
import 'package:portfolio/core/style/style_repo.dart';
import 'package:portfolio/core/widgets/svg_icon.dart';
import 'package:portfolio/gen/assets.gen.dart';
import 'info_card.dart';


class ResponsiveCards extends StatelessWidget {
  const ResponsiveCards({super.key});


  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final count = c.maxWidth > 900 ? 2 : 1;
        return
          GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: count,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 3.5,

          ),
          children:  [
            InfoCard(
              title: 'UI/UX Design',
              desc: 'Modern, attractive, and user-friendly designs.',
              icon:SvgIcon(size: 40,icon: Assets.icons.ui,color: StyleRepo.blueAmber,) ,),
            InfoCard(title: 'Mobile Apps', desc: 'Developing beautiful and functional applications for Android and iOS.',
              icon: SvgIcon(size: 40,icon: Assets.icons.mobile,color: StyleRepo.blueAmber),),
            InfoCard(title: 'API Integration',
              desc: 'Seamless integration of RESTful APIs using Dio & Retrofit for robust data handling.',
              icon: SvgIcon(size: 40,icon: Assets.icons.api,color: StyleRepo.blueAmber),),
            InfoCard(title: 'Clean Architecture',
              desc: 'Scalable & maintainable code.',
              icon: SvgIcon(size: 40,icon: Assets.icons.clean,color: StyleRepo.blueAmber),),
          ],
        );
      },
    );
  }
}