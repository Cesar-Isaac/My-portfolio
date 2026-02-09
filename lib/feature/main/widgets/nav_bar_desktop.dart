import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/style_repo.dart';
import '../controller.dart';

class NavBarDesktop extends StatelessWidget {
  const NavBarDesktop({super.key});

  @override
  Widget build(BuildContext context) {
     Get.find<MainPageController>();

    return SizedBox(
      height: MediaQuery.sizeOf(context).height*0.09,
      width: double.infinity,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: StyleRepo.grey1,
          border: Border(
            bottom: BorderSide(
              color: Colors.white.withOpacity(0.08),
            ),
          ),
        ),
        child: Row(
          children: [
            _NavItem(title: 'About', index: 0),
            _NavItem(title: 'Resume', index: 1),
            _NavItem(title: 'Portfolio', index: 2),

          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String title;
  final int index;

  const _NavItem({required this.title, required this.index});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainPageController>();

    return Obx(
            (){
              final isActive = controller.currentPage.value == index;

              return TextButton(
              onPressed: () => controller.currentPage.value = index,
              child: Text(
                title,
                style: TextStyle(
                  color: isActive ? StyleRepo.blueAmber : Colors.white70,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
            }
    );

  }
}
