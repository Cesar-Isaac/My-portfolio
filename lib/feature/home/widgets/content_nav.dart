import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/style/style_repo.dart';
import '../controller.dart';

class ContentNavbar extends StatelessWidget {
  const ContentNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LayoutController>();

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: StyleRepo.grey1,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Obx(
            () => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _NavItem(title: 'About', index: 0),
            _NavItem(title: 'Resume', index: 1),
            _NavItem(title: 'Portfolio', index: 2),
            _NavItem(title: 'Contact', index: 3),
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
    final controller = Get.find<LayoutController>();
    final isActive = controller.currentSection.value == index;

    return GestureDetector(
      onTap: () => controller.currentSection.value = index,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? StyleRepo.black : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? StyleRepo.blueAmber : Colors.white70,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
