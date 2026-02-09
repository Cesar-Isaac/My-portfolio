import 'package:get/get.dart';

class PortfolioCardController extends GetxController {
  var isHover = false.obs;

  void setHover(bool value) {
    isHover.value = value;
  }
}
