import 'package:flutter/material.dart';
import 'package:wifi_scan/wifi_scan.dart';
import 'helper_functions.dart';

class WiFiSection extends StatelessWidget {
  final List<WiFiAccessPoint> wifiNetworks;
  final String? currentWiFiName;
  final String? currentWiFiIP;
  final String? selectedWiFi;
  final bool isWiFiScanning;
  final VoidCallback onRefresh;
  final Function(String) onNetworkSelected;

  const WiFiSection({
    super.key,
    required this.wifiNetworks,
    required this.currentWiFiName,
    required this.currentWiFiIP,
    required this.selectedWiFi,
    required this.isWiFiScanning,
    required this.onRefresh,
    required this.onNetworkSelected,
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
                Icon(Icons.wifi, color: Color(0xff20344b), size: 24),
                SizedBox(width: 8),
                Text(
                  "WiFi Networks",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff20344b),
                  ),
                ),
              ],
            ),
            IconButton(
              icon: isWiFiScanning
                  ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xff20344b),
                ),
              )
                  : Icon(Icons.refresh, color: Color(0xff20344b)),
              onPressed: isWiFiScanning ? null : onRefresh,
            ),
          ],
        ),

        SizedBox(height: 10),

        if (currentWiFiName != null) ...[
          Card(
            color: Color(0xff20344b).withOpacity(0.001),
            elevation: 2,
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(Icons.wifi, color: Color(0xff20344b)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Connected to:",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          currentWiFiName!,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (currentWiFiIP != null)
                          Text(
                            "IP: $currentWiFiIP",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                      ],
                    ),
                  ),
                  Icon(Icons.check_circle, color: Colors.green),
                ],
              ),
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Available Networks:",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 8),
        ],

        if (isWiFiScanning)
          Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                children: [
                  CircularProgressIndicator(color: Color(0xff20344b)),
                  SizedBox(height: 12),
                  Text(
                    "Scanning for WiFi networks...",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          )
        else if (wifiNetworks.isEmpty)
          Card(
            elevation: 1,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.wifi_off, color: Colors.grey),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "No networks found. Click refresh to scan.",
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
              itemCount: wifiNetworks.length,
              itemBuilder: (context, index) {
                final network = wifiNetworks[index];
                bool isCurrentNetwork = network.ssid == currentWiFiName;

                return Card(
                  elevation: isCurrentNetwork ? 2 : 1,
                  margin: EdgeInsets.only(bottom: 8),
                  color: isCurrentNetwork
                      ? Color(0xff20344b).withOpacity(0.05)
                      : null,
                  child: ListTile(
                    leading: Icon(
                      NetworkHelpers.getWiFiIcon(network.level),
                      color: NetworkHelpers.getWiFiSignalColor(network.level),
                    ),
                    title: Text(
                      network.ssid,
                      style: TextStyle(
                        fontWeight: isCurrentNetwork
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              network.capabilities.contains('WPA') ||
                                  network.capabilities.contains('WEP')
                                  ? Icons.lock
                                  : Icons.lock_open,
                              size: 14,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 4),
                            Text(
                              network.capabilities.contains('WPA3')
                                  ? 'WPA3'
                                  : network.capabilities.contains('WPA2')
                                  ? 'WPA2'
                                  : network.capabilities.contains('WPA')
                                  ? 'WPA'
                                  : network.capabilities.contains('WEP')
                                  ? 'WEP'
                                  : 'Open',
                              style: TextStyle(fontSize: 12),
                            ),
                            SizedBox(width: 12),
                            Text(
                              "${network.level} dBm",
                              style: TextStyle(
                                fontSize: 12,
                                color: NetworkHelpers.getWiFiSignalColor(
                                    network.level),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: isCurrentNetwork
                        ? Icon(Icons.check_circle, color: Colors.green)
                        : null,
                    selected: selectedWiFi == network.ssid,
                    onTap: () => onNetworkSelected(network.ssid),
                  ),
                );
              },
            ),
          ),

        if (isWiFiScanning && wifiNetworks.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: 8),
            child: Center(
              child: Text(
                "Found ${wifiNetworks.length} networks",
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