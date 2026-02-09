import 'package:flutter/material.dart';
import 'package:portfolio/core/style/style_repo.dart';
import 'package:portfolio/feature/home/widgets/profile_image.dart';

import 'contact_info.dart';

class SideProfile extends StatelessWidget {
  const SideProfile({super.key});


  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width*0.25,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: StyleRepo.grey,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: StyleRepo.white,
          width: 0.1
        )
      ),
      child: ListView(
        children:  [
          ProfileImage(),
          SizedBox(height: 16),
          Text('Cesar Isaac', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: StyleRepo.blueAmber)),
          SizedBox(height: 6),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: StyleRepo.grey1,
              borderRadius: BorderRadius.circular(10)
            ),
            child: Center(child: Text('Junior Flutter Developer',style: TextStyle(color: StyleRepo.white),)),
          ),
          Divider(height: 32),
          ContactInfo(),
        ],
      ),
    );
  }
}