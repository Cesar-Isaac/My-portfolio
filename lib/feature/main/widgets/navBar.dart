import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/style/style_repo.dart';


import '../../../core/widgets/svg_icon.dart';
import '../../../gen/assets.gen.dart';
import '../controller.dart';

class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainPageController>();
    return Obx(
          () => NavigationBar(
        onDestinationSelected: (page) => controller.currentPage.value = page,
        selectedIndex: controller.currentPage.value,
        backgroundColor: StyleRepo.black,
        destinations: [
          NavigationDestination(
            icon: SvgIcon(icon: Assets.icons.profile),
            // icon: Icon(Icons.home),
            label: 'About',
          ),
          NavigationDestination(
            icon: SvgIcon(icon: Assets.icons.resume),
            label: 'Resume',
          ),
          NavigationDestination(
            icon: SvgIcon(icon: Assets.icons.portfolio),
            label: 'Portfolio',
          ),
        ],
      ),
    );
  }
}
