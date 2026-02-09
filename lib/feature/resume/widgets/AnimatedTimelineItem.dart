import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../model/experince.dart';
import 'time_line_item.dart';
import '../controller.dart';

class AnimatedTimelineItem extends StatelessWidget {
  final ExperienceModel item;
  final int index;

  const AnimatedTimelineItem({
    super.key,
    required this.item,
    required this.index,
  });

  Future<void> _openLink() async {
    if (item.link == null) return;

    final uri = Uri.parse(item.link!);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      AnimatedTimelineItemController(),
      tag: '$index-${item.title}',
    );

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 600 + index * 150),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
            child: child,
          ),
        );
      },
      child: MouseRegion(
        onEnter: (_) => controller.onEnter(),
        onExit: (_) => controller.onExit(),
        cursor: item.link != null
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        child: InkWell(
          onTap: item.link != null ? _openLink : null,
          child: Obx(
                () => TimelineItem(
              item: item,
              highlight:
              controller.isHovered.value && item.link != null,
            ),
          ),
        ),
      ),
    );
  }
}
