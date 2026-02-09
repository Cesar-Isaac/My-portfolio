import 'package:flutter/material.dart';

import '../../../core/style/style_repo.dart';
import '../model/experince.dart';

class TimelineItem extends StatelessWidget {
  final ExperienceModel item;
  final bool highlight;

  const TimelineItem({
    required this.item,
    required this.highlight,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor =
    highlight ? StyleRepo.blueAmber : StyleRepo.white;

    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: highlight
                      ? StyleRepo.blueAmber
                      : StyleRepo.grey,
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: 2,
                height: 140,
                color: StyleRepo.grey,
              ),
            ],
          ),
          const SizedBox(width: 24),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: activeColor,
                        ),
                      ),
                    ),
                    if (item.link != null) ...[
                      const SizedBox(width: 8),
                      Icon(
                        Icons.open_in_new,
                        size: 16,
                        color: activeColor,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 6),

                Text(
                  item.company,
                  style: TextStyle(
                    color: highlight
                        ? StyleRepo.blueAmber.withOpacity(0.8)
                        : StyleRepo.softGrey,
                  ),
                ),
                const SizedBox(height: 4),

                Text(
                  item.date,
                  style: const TextStyle(
                    color: StyleRepo.blueAmber,
                  ),
                ),
                const SizedBox(height: 12),

                Text(
                  item.description,
                  style: TextStyle(
                    color: activeColor.withOpacity(0.9),
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


