import 'package:get/get.dart';

class AnimatedTimelineItemController extends GetxController {
  final isHovered = false.obs;

  void onEnter() => isHovered.value = true;
  void onExit() => isHovered.value = false;
}
