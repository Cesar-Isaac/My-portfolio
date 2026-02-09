import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/responsive_value.dart';


class ProfileImage extends StatelessWidget {
  final double size;
  const ProfileImage({super.key, this.size = 160});


  @override
  Widget build(BuildContext context) {
    final double size = context.responsiveValue(
      mobile: 110.0,
      tablet: 160.0,
      desk: 250.0,
    );
    return CircleAvatar(
      radius: size/2,
      backgroundImage: const AssetImage('assets/images/profile.jpg'),
    );
  }
}


