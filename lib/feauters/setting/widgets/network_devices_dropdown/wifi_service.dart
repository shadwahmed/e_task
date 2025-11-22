import 'package:flutter/material.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:wifi_scan/wifi_scan.dart';

class WiFiService {
  static Future<Map<String, String?>> getCurrentWiFiInfo() async {
    try {
      final info = NetworkInfo();
      String? wifiName = await info.getWifiName();
      wifiName = wifiName?.replaceAll('"', '');
      String? wifiIP = await info.getWifiIP();

      return {'name': wifiName, 'ip': wifiIP};
    } catch (e) {
      debugPrint("Error getting current WiFi info: $e");
      return {'name': null, 'ip': null};
    }
  }

  static Future<List<WiFiAccessPoint>> scanWiFiNetworks() async {
    try {
      final canScan = await WiFiScan.instance.canStartScan();

      if (canScan == CanStartScan.yes) {
        await WiFiScan.instance.startScan();

        await Future.delayed(Duration(seconds: 3));

        final results = await WiFiScan.instance.getScannedResults();
        return results;
      } else if (canScan == CanStartScan.noLocationPermissionRequired) {
        throw Exception("Location Permission Required");
      } else if (canScan == CanStartScan.noLocationPermissionDenied) {
        throw Exception("Location Permission Denied");
      } else if (canScan == CanStartScan.noLocationServiceDisabled) {
        throw Exception("Location Service Disabled");
      } else {
        throw Exception("WiFi Scan Not Available");
      }
    } catch (e) {
      debugPrint("WiFi scan error: $e");
      rethrow;
    }
  }
}