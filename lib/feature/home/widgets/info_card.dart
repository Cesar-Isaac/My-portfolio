import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/responsive_value.dart';
import 'package:portfolio/core/style/style_repo.dart';

class InfoCard extends StatelessWidget {
  Widget icon;
  String title;
  String desc;

   InfoCard({super.key, required this.icon, required this.title,required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow:  [
          BoxShadow(
            color: StyleRepo.black,
            blurRadius: 12,
            spreadRadius: 1,
            offset: Offset(0, 4),
          ),
        ],
        color: StyleRepo.grey,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: StyleRepo.white,
          width: 0.1
        )
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child:
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            icon,
            SizedBox(width: 10,),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,style: TextStyle(fontWeight: FontWeight.bold,color: StyleRepo.white,fontSize: 30),),

                  Expanded(child: Text(desc,style: TextStyle(color: StyleRepo.white,fontSize: 15),))
                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}
