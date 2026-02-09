import 'package:flutter/widgets.dart';

import '../constants/breakepoints.dart';

extension ResponsiveExt on BuildContext {
  responsiveValue({
    required dynamic mobile,
    required dynamic tablet,
    dynamic desk,
  }) {
    if (MediaQuery.sizeOf(this).width < mobileWidth) {
      return mobile;
    } else if (MediaQuery.sizeOf(this).width < tabletWidth) {
      return tablet;
    }
    return desk ?? tablet;
    //instead of
    // if(desk!=null){
    //   return desk;
    // }else{
    //   return tablet;
    // }
  }
}

