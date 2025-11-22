import 'package:flutter/material.dart';

class NetworkHelpers {
  static IconData getWiFiIcon(int level) {
    if (level >= -50) return Icons.wifi;
    if (level >= -60) return Icons.wifi;
    if (level >= -70) return Icons.network_wifi_2_bar;
    return Icons.network_wifi_1_bar;
  }

  static Color getWiFiSignalColor(int level) {
    if (level >= -50) return Colors.green;
    if (level >= -60) return Colors.lightGreen;
    if (level >= -70) return Colors.orange;
    return Colors.red;
  }

  static Color getRssiColor(int rssi) {
    if (rssi >= -50) return Colors.green;
    if (rssi >= -70) return Colors.orange;
    return Colors.red;
  }
}