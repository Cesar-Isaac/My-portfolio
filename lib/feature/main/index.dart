import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/feature/main/controller.dart';
import 'package:portfolio/feature/main/widgets/navBar.dart';
import 'package:portfolio/feature/main/widgets/nav_bar_desktop.dart';

import '../../core/style/style_repo.dart';
import '../home/index.dart';
import '../home/widgets/side_profile.dart';
import 'widgets/mobile_header.dart';
import '../portfolio/index.dart';
import '../resume/index.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MainPageController());

    return Scaffold(
      body: Column(
        children: [
          /// Navbar
          context.responsiveValue(
            mobile: const MobileHeader(),
            tablet: const MobileHeader(),
            desktop: const NavBarDesktop(),
          ),

          /// Content
          Expanded(
            child: context.responsiveValue(
              mobile: _buildBody(controller),
              tablet: _buildBody(controller),
              desktop: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: const SideProfile(),
                  ),
                  // const SizedBox(width: 20),
                  Expanded(child: _buildBody(controller)),
                ],
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: context.responsiveValue(
        mobile: const NavBar(),
        tablet: const NavBar(),
        desktop: const SizedBox(),
      ),
    );
  }

  Widget _buildBody(MainPageController controller) {
    return Obx(
          () => switch (controller.currentPage.value) {
            0 => const AboutPage(),
            1 => const ResumePage(),
            2 => const PortfolioPage(),
            _ => const ColoredBox(color: StyleRepo.black),
      },
    );
  }
}
