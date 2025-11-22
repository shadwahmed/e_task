import 'package:easacc_task/core/resources/color_manager.dart';
import 'package:easacc_task/core/resources/values_manager.dart';
import 'package:easacc_task/feauters/setting/manager/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/resources/app_strings.dart' show AppStrings;
import '../widgets/network_devices_dropdown/network_devices_dropdown.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(AppPadding.p8),
          child: const Text(
            AppStrings.settings,
            style: TextStyle(color: Colors.white),
          ),
        ),
        backgroundColor: ColorManager.primaryColor,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppPadding.p20),
          child: Column(
            children: [
              const SizedBox(height: 15),
              const Text(
                AppStrings.enterUrlToLoad,
                style: TextStyle(
                  fontSize: 18,
                  color: ColorManager.primaryColor,
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: controller.urlController,
                decoration: InputDecoration(
                  labelText: AppStrings.websiteUrl,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  controller.saveUrl();
                },
                child: const Text(
                  AppStrings.saveUrl,
                  style: TextStyle(color: ColorManager.primaryColor),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                height: 415,
                child: SingleChildScrollView(child: NetworkDeviceDropdown()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
