import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/style/style_repo.dart';
import '../../../core/widgets/svg_icon.dart';
import '../../../gen/assets.gen.dart';
import '../controller.dart';

class ContactInfo extends StatelessWidget {
  const ContactInfo({super.key});


  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LayoutController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:  [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: StyleRepo.grey1,
                  borderRadius: BorderRadius.circular(12)
              ),
              child: Center(child: SvgIcon(icon: Assets.icons.email,color: StyleRepo.blueAmber,)),
            ),
            SizedBox(width: 10,),
            Expanded(child: Text('Email: cesarisaac007@gmail.com',style: TextStyle(color: StyleRepo.white),)),
          ],
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: StyleRepo.grey1,
                  borderRadius: BorderRadius.circular(12)
              ),
              child: Center(child: SvgIcon(icon: Assets.icons.phone,color: StyleRepo.blueAmber,)),
            ),
            SizedBox(width: 10,),
            Expanded(child: Text('Phone: +963 954534719',style: TextStyle(color: StyleRepo.white),)),
          ],
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: StyleRepo.grey1,
                  borderRadius: BorderRadius.circular(12)
              ),
              child: Center(child: SvgIcon(icon: Assets.icons.calendar,color: StyleRepo.blueAmber,)),
            ),
            SizedBox(width: 10,),
            Expanded(child: Text('Birthday: Feb,19,2004',style: TextStyle(color: StyleRepo.white),)),
          ],
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: StyleRepo.grey1,
                  borderRadius: BorderRadius.circular(12)
              ),
              child: Center(child: SvgIcon(icon: Assets.icons.locationPin,color: StyleRepo.blueAmber,)),
            ),
            SizedBox(width: 10,),
            Expanded(child: Text('Location: Damascus, Syria',style: TextStyle(color: StyleRepo.white),)),
          ],
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: StyleRepo.grey1,
                  borderRadius: BorderRadius.circular(12)
              ),
              child: Center(child: SvgIcon(icon: Assets.icons.language,color: StyleRepo.blueAmber,)),
            ),
            SizedBox(width: 10,),
            Expanded(child: Text('Language: Arabic (Native language) - English',style: TextStyle(color: StyleRepo.white),)),
          ],
        ),
        SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InkWell(
                onTap: ()=> controller.openUrl("https://github.com/Cesar-Isaac"),
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      color: StyleRepo.grey1,
                      borderRadius: BorderRadius.circular(12)
                  ),
                  child: Center(child: SvgIcon(icon: Assets.icons.github,color: StyleRepo.blueAmber,)),
                ),
              ),

              InkWell(
                onTap: ()=>controller.openUrl(
                  "https://www.linkedin.com/in/cesar-isaac-835203338",
                ),
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      color: StyleRepo.grey1,
                      borderRadius: BorderRadius.circular(12)
                  ),
                  child: Center(child: SvgIcon(icon: Assets.icons.linkedin,color: StyleRepo.blueAmber,)),
                ),
              ),
            ],
          ),
        ),

      ],
    );
  }
}