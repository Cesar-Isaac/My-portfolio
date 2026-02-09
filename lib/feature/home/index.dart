import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

import 'package:portfolio/feature/home/widgets/content_area.dart';


import 'controller.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LayoutController());

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ContentArea(),
    );

  }
}
