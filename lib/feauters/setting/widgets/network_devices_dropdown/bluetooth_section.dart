import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'helper_functions.dart';

class BluetoothSection extends StatelessWidget {
  final List<ScanResult> bluetoothDevices;
  final String? selectedBluetooth;
  final bool isBluetoothScanning;
  final VoidCallback onRefresh;
  final Function(String) onDeviceSelected;

  const BluetoothSection({
    super.key,
    required this.bluetoothDevices,
    required this.selectedBluetooth,
    required this.isBluetoothScanning,
    required this.onRefresh,
    required this.onDeviceSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.bluetooth, color: Color(0xff20344b), size: 24),
                SizedBox(width: 8),
                Text(
                  "Bluetooth Devices",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff20344b),
                  ),
                ),
              ],
            ),
            IconButton(
              icon: isBluetoothScanning
                  ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xff20344b),
                ),
              )
                  : Icon(Icons.refresh, color: Color(0xff20344b)),
              onPressed: isBluetoothScanning ? null : onRefresh,
            ),
          ],
        ),

        SizedBox(height: 12),

        if (isBluetoothScanning && bluetoothDevices.isEmpty)
          Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                children: [
                  CircularProgressIndicator(color: Color(0xff20344b)),
                  SizedBox(height: 12),
                  Text(
                    "Scanning for devices...",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          )
        else if (bluetoothDevices.isEmpty)
          Card(
            elevation: 1,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.bluetooth_disabled, color: Colors.grey),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "No devices found. Make sure Bluetooth is on and devices are discoverable.",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          Container(
            constraints: BoxConstraints(maxHeight: 300),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: bluetoothDevices.length,
              itemBuilder: (context, index) {
                final result = bluetoothDevices[index];
                final device = result.device;
                final rssi = result.rssi;

                String deviceName = device.platformName.isNotEmpty
                    ? device.platformName
                    : "Unknown Device";

                return Card(
                  elevation: 1,
                  margin: EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: Icon(
                      Icons.bluetooth,
                      color: Color(0xff20344b),
                    ),
                    title: Text(
                      deviceName,
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          device.remoteId.toString(),
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.signal_cellular_alt,
                              size: 14,
                              color: NetworkHelpers.getRssiColor(rssi),
                            ),
                            SizedBox(width: 4),
                            Text(
                              "$rssi dBm",
                              style: TextStyle(
                                fontSize: 12,
                                color: NetworkHelpers.getRssiColor(rssi),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    selected: selectedBluetooth == device.remoteId.toString(),
                    onTap: () => onDeviceSelected(device.remoteId.toString()),
                  ),
                );
              },
            ),
          ),

        if (isBluetoothScanning && bluetoothDevices.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: 8),
            child: Center(
              child: Text(
                "Found ${bluetoothDevices.length} devices",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
      ],
    );
  }
}