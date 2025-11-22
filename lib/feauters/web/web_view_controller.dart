import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:easacc_task/core/utils/storage_services.dart';

import '../setting/manager/setting_controller.dart';

class WebViewScreenController extends GetxController {
  late WebViewController webController;

  RxInt loadingProgress = 0.obs;
  RxString url = "".obs;

  @override
  void onInit() async {
    super.onInit();

    final settings = Get.find<SettingsController>();

    String storedUrl = await StorageService.getUrl();
    url.value = storedUrl;

    if (storedUrl.isNotEmpty) {
      webController = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (progress) {
              loadingProgress.value = progress;
            },
          ),
        )
        ..loadRequest(Uri.parse(storedUrl));

      ever(settings.savedUrl, (newUrl) {
        url.value = newUrl;
        webController.loadRequest(Uri.parse(newUrl));
      });
    }
  }
}
