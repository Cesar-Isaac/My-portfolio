import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';


class LayoutController extends GetxController {
  final showContact = false.obs;
  final currentSection = 0.obs;

  Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }



}