import 'package:flutter/material.dart';

import '../../../core/style/style_repo.dart';

class DesktopNavbar extends StatelessWidget {
  const DesktopNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          color: StyleRepo.grey.withOpacity(0.9),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: StyleRepo.white, width: 0.2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            _NavItem(title: 'About', active: true),
            _NavItem(title: 'Resume'),
            _NavItem(title: 'Portfolio'),
            _NavItem(title: 'Contact'),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String title;
  final bool active;

  const _NavItem({required this.title, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: active ? Colors.cyanAccent : Colors.white70,
        ),
      ),
    );
  }
}
