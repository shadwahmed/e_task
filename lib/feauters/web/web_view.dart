import 'package:easacc_task/core/resources/color_manager.dart';
import 'package:easacc_task/core/resources/values_manager.dart';
import 'package:easacc_task/feauters/web/web_view_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewScreen extends GetView<WebViewScreenController> {
  const WebViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.url.value.isEmpty) {
        return Scaffold(
          appBar: AppBar(
            title: Padding(
              padding: const EdgeInsets.all(AppPadding.p8),
              child: const Text(
                "Web View",
                style: TextStyle(color: Colors.white),
              ),
            ),
            backgroundColor: ColorManager.primaryColor,
          ),
          body: const Center(
            child: Text("Link is empty", style: TextStyle(fontSize: 18)),
          ),
        );
      }

      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text("Web View", style: TextStyle(color: Colors.white)),
          backgroundColor: ColorManager.primaryColor,
        ),
        body: Stack(
          children: [
            WebViewWidget(controller: controller.webController),
            Obx(() {
              if (controller.loadingProgress.value < 100) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(
                        value: controller.loadingProgress.value / 100,
                      ),
                      const SizedBox(height: 10),
                      Text("${controller.loadingProgress.value}%"),
                    ],
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            }),
          ],
        ),
      );
    });
  }
}
