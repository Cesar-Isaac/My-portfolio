import 'package:flutter/material.dart';

import 'style_repo.dart';

// abstract class AppStyle {
//   static ThemeData light = ThemeData(
//     listTileTheme: const ListTileThemeData(
//       textColor: StyleRepo.black,
//     ),
//     navigationBarTheme: NavigationBarThemeData(
//       iconTheme: WidgetStateProperty.resolveWith(
//             (states) {
//           if (states.contains(WidgetState.selected)) {
//             return IconThemeData(color: StyleRepo.blueAmber);
//           }
//           return IconThemeData(color: StyleRepo.grey);
//         },
//       ),
//     ),
//   );
//
//   static ThemeData dark = ThemeData();
// }
class AppStyle {
  static ThemeData get theme {
    return ThemeData(
      primaryColor: StyleRepo.blueAmber,
      scaffoldBackgroundColor: const Color(0xFF121212),
      cardColor: const Color(0xFF181A20),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: StyleRepo.amberOverLay,
        labelTextStyle: WidgetStateProperty.resolveWith((states){
          if (states.contains(WidgetState.selected)) {
            return TextStyle(color: StyleRepo.blueAmber);
          }
          return TextStyle(color: StyleRepo.softGrey1);
        }),
        iconTheme: WidgetStateProperty.resolveWith(
              (states) {
            if (states.contains(WidgetState.selected)) {
              return IconThemeData(color: StyleRepo.blueAmber);
            }
            return IconThemeData(color: StyleRepo.softGrey1);
          },
        ),
      ),
    );
  }
}