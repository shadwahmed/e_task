import 'package:easacc_task/core/utils/storage_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  TextEditingController urlController = TextEditingController();
  RxString savedUrl = "".obs;

  @override
  void onInit() async {
    super.onInit();
    String url = await StorageService.getUrl();
    urlController.text = url;
    savedUrl.value = url;
  }

  saveUrl() async {
    String url = urlController.text.trim();

    if (!url.startsWith("http")) {
      url = "https://$url";
    }

    await StorageService.saveUrl(url);

    savedUrl.value = url;

    Get.snackbar("Saved", "URL saved successfully");
  }
}
