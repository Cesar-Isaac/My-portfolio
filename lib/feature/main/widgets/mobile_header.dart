import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/style/style_repo.dart';
import 'package:portfolio/feature/home/widgets/profile_image.dart';

import '../../home/widgets/contact_info.dart';
import '../controller.dart';


class MobileHeader extends StatelessWidget {
  const MobileHeader({super.key});


  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainPageController>();
    return Card(
      color: StyleRepo.black,
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const ProfileImage(size: 100),
            const SizedBox(height: 12),
            Text('Cesar Isaac', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: StyleRepo.blueAmber)),
            SizedBox(height: 6),
            IntrinsicWidth(
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: StyleRepo.grey1,
                    borderRadius: BorderRadius.circular(10)
                ),
                child: Center(child: Text('Junior Flutter Developer',style: TextStyle(color: StyleRepo.white),)),
              ),
            ),
            SizedBox(height: 6),

            Obx(
                  () => ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(StyleRepo.grey1)
                    ),
                onPressed: () => controller.showContact.toggle(),
                child: Text(controller.showContact.value ? 'Hide Contact' : 'Show Contact',style: TextStyle(color: StyleRepo.blueAmber),),
              ),
            ),
            Obx(() => controller.showContact.value
                ? const Padding(
              padding: EdgeInsets.only(top: 12),
              child: ContactInfo(),
            )
                : const SizedBox()),
          ],
        ),
      ),
    );
  }
}