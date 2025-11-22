import 'dart:io';
import 'package:easacc_task/feauters/setting/widgets/network_devices_dropdown/wifi_section.dart';
import 'package:easacc_task/feauters/setting/widgets/network_devices_dropdown/wifi_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wifi_scan/wifi_scan.dart';
import 'bluetooth_section.dart';

class NetworkDeviceDropdown extends StatefulWidget {
  const NetworkDeviceDropdown({super.key});

  @override
  State<NetworkDeviceDropdown> createState() => _NetworkDeviceDropdownState();
}

class _NetworkDeviceDropdownState extends State<NetworkDeviceDropdown> {
  List<ScanResult> bluetoothDevices = [];
  String? selectedBluetooth;
  bool isBluetoothScanning = false;

  List<WiFiAccessPoint> wifiNetworks = [];
  String? currentWiFiName;
  String? currentWiFiIP;
  String? selectedWiFi;
  bool isWiFiScanning = false;

  @override
  void initState() {
    super.initState();
    requestPermissionsAndScan();
  }

  @override
  void dispose() {
    FlutterBluePlus.stopScan();
    super.dispose();
  }

  Future<void> requestPermissionsAndScan() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.bluetooth,
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.locationWhenInUse,
    ].request();

    bool allGranted = statuses.values.every((status) => status.isGranted);

    if (allGranted) {
      await getCurrentWiFiInfo();
      await scanWiFiNetworks();
      await scanBluetoothDevices();
    } else {
      _showPermissionError();
    }
  }

  void _showPermissionError() {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("All permissions are required to scan networks"),
          backgroundColor: Colors.red,
          action: SnackBarAction(
            label: 'Settings',
            textColor: Colors.white,
            onPressed: () => openAppSettings(),
          ),
        ),
      );
    }
  }

  Future<void> getCurrentWiFiInfo() async {
    final info = await WiFiService.getCurrentWiFiInfo();
    if (mounted) {
      setState(() {
        currentWiFiName = info['name'];
        currentWiFiIP = info['ip'];
      });
    }
  }

  Future<void> scanWiFiNetworks() async {
    if (isWiFiScanning) return;

    setState(() {
      isWiFiScanning = true;
      wifiNetworks.clear();
      selectedWiFi = null;
    });

    try {
      final results = await WiFiService.scanWiFiNetworks();
      if (mounted) {
        setState(() {
          wifiNetworks = results;
        });
      }
    } catch (e) {
      debugPrint("WiFi scan error: $e");
      _showError("WiFi Scan Error", e.toString());
    } finally {
      if (mounted) {
        setState(() => isWiFiScanning = false);
      }
    }
  }

  Future<void> scanBluetoothDevices() async {
    if (isBluetoothScanning) return;

    setState(() {
      isBluetoothScanning = true;
      bluetoothDevices.clear();
      selectedBluetooth = null;
    });

    try {
      if (Platform.isAndroid) {
        var adapterState = await FlutterBluePlus.adapterState.first;
        if (adapterState != BluetoothAdapterState.on) {
          _showBluetoothOffDialog();
          setState(() => isBluetoothScanning = false);
          return;
        }
      }

      await FlutterBluePlus.startScan(
        timeout: const Duration(seconds: 10),
        androidUsesFineLocation: true,
      );

      FlutterBluePlus.scanResults.listen((results) {
        if (mounted) {
          setState(() {
            bluetoothDevices = results;
          });
        }
      });

      await Future.delayed(const Duration(seconds: 10));
      await FlutterBluePlus.stopScan();
    } catch (e) {
      debugPrint("Bluetooth scan error: $e");
      _showError("Bluetooth Error", e.toString());
    } finally {
      if (mounted) {
        setState(() => isBluetoothScanning = false);
      }
    }
  }

  void _showBluetoothOffDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Bluetooth is Off'),
        content: Text('Please turn on Bluetooth to scan for devices.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showError(String title, String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("$title: $message"),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 4),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WiFiSection(
          wifiNetworks: wifiNetworks,
          currentWiFiName: currentWiFiName,
          currentWiFiIP: currentWiFiIP,
          selectedWiFi: selectedWiFi,
          isWiFiScanning: isWiFiScanning,
          onRefresh: () async {
            await getCurrentWiFiInfo();
            await scanWiFiNetworks();
          },
          onNetworkSelected: (ssid) {
            setState(() {
              selectedWiFi = ssid;
            });
          },
        ),

        SizedBox(height: 15),
        Divider(thickness: 1),
        SizedBox(height: 15),

        BluetoothSection(
          bluetoothDevices: bluetoothDevices,
          selectedBluetooth: selectedBluetooth,
          isBluetoothScanning: isBluetoothScanning,
          onRefresh: scanBluetoothDevices,
          onDeviceSelected: (deviceId) {
            setState(() {
              selectedBluetooth = deviceId;
            });
          },
        ),
      ],
    );
  }
}
