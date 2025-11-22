import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BluetoothService {
  static Future<void> scanBluetoothDevices({
    required Function(List<ScanResult>) onDevicesFound,
    required VoidCallback onError,
  }) async {
    try {
      if (Platform.isAndroid) {
        var adapterState = await FlutterBluePlus.adapterState.first;
        if (adapterState != BluetoothAdapterState.on) {
          throw Exception('Bluetooth is off');
        }
      }

      await FlutterBluePlus.startScan(
        timeout: const Duration(seconds: 10),
        androidUsesFineLocation: true,
      );

      FlutterBluePlus.scanResults.listen((results) {
        onDevicesFound(results);
      });

      await Future.delayed(const Duration(seconds: 10));
      await FlutterBluePlus.stopScan();
    } catch (e) {
      debugPrint("Bluetooth scan error: $e");
      onError();
      rethrow;
    }
  }

  static Future<void> stopScan() async {
    await FlutterBluePlus.stopScan();
  }
}