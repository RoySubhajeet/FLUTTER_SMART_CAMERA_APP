// device_discovery_screen.dart
import 'dart:io';

import 'package:EdzeSmart/utils/networkUtils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/src/widgets/icon.dart' as icon;

import '../Events/video_list_screen_widget.dart';
import '../core/app_theme.dart';
import '../utils/utils.dart';
import 'live_stream_screen.dart';

// Define the command port here as it's used in this file
const int DEVICE_HTTP_COMMAND_PORT = 8081;
const int DEVICE_HTTP_STREAM_PORT = 8080; // Also define stream port for clarity

// Define the specific device type we are looking for
const String EDZE_SMART_CAMERA_DEVICE_TYPE =
    "urn:schemas-upnp-org:device:SmartCamera:1";

class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key});

  @override
  State<HomeWidget> createState() => _DeviceDiscoveryScreenState();
}

class _DeviceDiscoveryScreenState extends State<HomeWidget> {
  List<Map<String, String>> discoveredDevices = [];
  bool _isSearching = false;
  String? _deviceIp;
  Utils _utils = Utils();

  @override
  void initState() {
    super.initState();
    _startDiscovery();
  }

  @override
  void dispose() {
    // _deviceDiscoverer.stop();
    super.dispose();
  }

  void _startDiscovery() async {
    setState(() {
      _isSearching = true;
      discoveredDevices.clear();
      _deviceIp = null;
    });

    const ssdpMessage = '''
M-SEARCH * HTTP/1.1
HOST:239.255.255.250:1900
MAN:"ssdp:discover"
MX:2
ST:urn:schemas-upnp-org:device:SmartCamera:1

''';

    final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    socket.broadcastEnabled = true;

    socket.send(
      utf8.encode(ssdpMessage),
      InternetAddress('239.255.255.250'),
      1900,
    );

    print("SSDP: Discovery message sent.");

    socket.listen((RawSocketEvent event) {
      if (event == RawSocketEvent.read) {
        final datagram = socket.receive();
        if (datagram == null) return;

        final response = utf8.decode(datagram.data);
        final headers = _parseSSDPResponse(response);

        if (headers.containsKey('LOCATION') &&
            headers['ST'] == EDZE_SMART_CAMERA_DEVICE_TYPE) {
          final uri = Uri.tryParse(headers['LOCATION']!);
          if (uri != null &&
              uri.scheme == 'http' &&
              uri.port == DEVICE_HTTP_STREAM_PORT) {
            print("SSDP: Matching EDZE camera found at ${uri.host}");

            final device = {
              'friendlyName': 'EDZE Camera',
              'modelName': 'Unknown',
              'ip': uri.host,
              'url': uri.toString(),
            };

            if (!discoveredDevices.any((d) => d['ip'] == uri.host)) {
              setState(() {
                discoveredDevices.add(device);
                _deviceIp = uri.host;
                _isSearching = false;
              });
              getAllDeviceNames();
              socket.close();
            }
          }
        }
      }
    });

    Future.delayed(const Duration(seconds: 15), () {
      if (_isSearching) {
        setState(() => _isSearching = false);

        socket.close();
        print("SSDP: Discovery timed out.");
      }
    });
  }

  Future<void> getAllDeviceNames() async {
    final nwUtils = NetworkUtils();

    for (int i = 0; i < discoveredDevices.length; i++) {
      final device = discoveredDevices[i];
      final ip = device['ip'];
      if (ip != null) {
        String? deviceName = await nwUtils.getDeviceName(ip);
        print("Response Body: ${deviceName}");
        discoveredDevices[i]['device_name'] = deviceName ?? 'Unknown Device';
      }
    }

    setState(() {}); // Refresh UI
  }

  Map<String, String> _parseSSDPResponse(String response) {
    final lines = response.split('\r\n');
    final headers = <String, String>{};

    for (var line in lines) {
      final index = line.indexOf(':');
      if (index > 0) {
        final key = line.substring(0, index).trim().toUpperCase();
        final value = line.substring(index + 1).trim();
        headers[key] = value;
      }
    }
    return headers;
  }

  Future<void> _sendCommand(
      String command, Map<String, dynamic> arguments) async {
    if (_deviceIp == null) {
      print("No EDZE Smart Camera IP found to send command.");
      return;
    }

    final url = Uri.http('$_deviceIp:${DEVICE_HTTP_COMMAND_PORT}', '/command');
    final payload = json.encode({
      "command": command,
      "arguments": arguments,
    });

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: payload,
      );

      if (response.statusCode == 200) {
        print(
            'Command "$command" sent successfully. Response: ${response.body}');
      } else {
        print(
            'Failed to send command "$command". Status: ${response.statusCode}, Body: ${response.body}');
      }
    } catch (e) {
      print('Error sending command "$command": $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.of(context).primary,
        title: Text(
          'Devices',
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontFamily: 'Montserrat', // or try 'Poppins', 'Raleway', 'Lato'
            letterSpacing: 1.2,
            shadows: [
              Shadow(
                color: Colors.black.withOpacity(0.3),
                offset: Offset(1, 1),
                blurRadius: 2,
              ),
            ],
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(
              Icons.more_vert, // Three dots icon
              color: Colors.white,
            ),
            onSelected: (String result) {
              if (result == 'refresh') {
                if (!_isSearching) {
                  _startDiscovery();
                }
              } else if (result == 'add_device') {
                _addDevice();
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: 'refresh',
                enabled: !_isSearching, // Disable if searching
                child: Row(
                  children: [
                    Icon(Icons.refresh, color: AppTheme.of(context).primary),
                    const SizedBox(width: 8),
                    Text(
                      _isSearching ? 'Refreshing...' : 'Refresh',
                      style: TextStyle(
                        color: _isSearching ? Colors.grey : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'add_device',
                child: Row(
                  children: [
                    Icon(Icons.add, color: AppTheme.of(context).primary),
                    SizedBox(width: 8),
                    Text('Add Device'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: _isSearching
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Replaces CircularProgressIndicator
                      SizedBox(
                        width: 40,
                        height: 40,
                        child: CupertinoActivityIndicator(
                          radius: 12,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Searching for Devices...',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: AppTheme.of(context).tertiary,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  )
                : discoveredDevices.isEmpty
                    ? Column(
                        children: [
                          SizedBox(height: 50),
                          Image(
                            image: AssetImage(
                                'assets/images/camera_placeholder.jpg'), // Corrected asset path
                            height: 150,
                            width: 150,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(height: 20),
                          Center(
                            child: Text(
                              'No Devices found. Tap refresh to try again.',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Poppins',
                                color: AppTheme.of(context).tertiary,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                        ],
                      )
                    : Row(
                        // Use a Row to place icon and text horizontally
                        children: [
                          Icon(
                            Icons.camera_alt, // Camera icon
                            color: AppTheme.of(context)
                                .primary, // Icon color from theme
                            size: 24, // Adjust size as needed
                          ),
                          const SizedBox(
                              width: 8), // Space between icon and text
                          Text(
                            'Discovered Devices', // Updated text as per your request
                            style: TextStyle(
                              fontSize: 14,
                              color: AppTheme.of(context).primary,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Montserrat',
                              letterSpacing: 1.2,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.3),
                                  offset: const Offset(1, 1),
                                  blurRadius: 2,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8), // Space before the line
                          Expanded(
                            // Makes the Divider take up remaining space
                            child: Divider(
                              color: AppTheme.of(context)
                                  .primary
                                  .withOpacity(0.5), // Color for the line
                              thickness: 1,
                              height: 1, // Minimal height for the line
                            ),
                          ),
                        ],
                      ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: discoveredDevices.length,
              itemBuilder: (context, index) {
                final device =
                    discoveredDevices[index]; // device is Map<String, String>
                // final ip = device['ip'];
                // final nwUtils = NetworkUtils();
                // await nwUtils.updateDeviceName(ip);

                //final uri = Uri.parse(device['url'] ?? '');

                return Card(
                  margin: const EdgeInsets.all(8.0),
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  child: InkWell(
                    onTap: () {
                      final deviceIpForAction = device['ip'];
                      if (deviceIpForAction != null) {
                        _showDeviceOptions(
                            context, deviceIpForAction); // Show bottom sheet
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Device IP not available.')),
                        );
                      }
                    },
                    child: Stack(
                      alignment: Alignment.bottomLeft,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            'assets/images/camera_placeholder.jpg', // Corrected asset path
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.vertical(
                                bottom: Radius.circular(15)),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.7),
                              ],
                            ),
                          ),
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                // Use device.friendlyName if available, else fallback
                                //'${device['friendlyName'] ?? 'EDZE Camera'} (${device['ip']})',
                                '${device['device_name'] ?? 'EDZE Camera'} ',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on, // GPS location icon
                                    color: Colors
                                        .white, // Or your preferred icon color
                                    size: 16, // Adjust size as needed
                                  ),
                                  const SizedBox(
                                      width: 4), // Space between icon and text
                                  Text(
                                    '${_utils.extractIpAddress(device['url']) ?? 'N/A'}', // Only show IP address
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _addDevice() {}
  void _showDeviceOptions(BuildContext context, String deviceIp) {
    showModalBottomSheet(
      context: context,
      backgroundColor:
          Colors.transparent, // Make background transparent for rounded corners
      builder: (BuildContext bc) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context)
                .canvasColor, // Use canvas color for bottom sheet background
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(25.0)),
          ),
          padding:
              const EdgeInsets.only(top: 16.0, bottom: 8.0), // Padding adjusted
          child: Column(
            mainAxisSize: MainAxisSize.min, // Make column as small as possible
            children: <Widget>[
              // Handle for drag down
              Container(
                height: 5,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
                margin: const EdgeInsets.only(bottom: 10),
              ),
              ListTile(
                leading:
                    Icon(Icons.videocam, color: AppTheme.of(context).primary),
                title: const Text(
                  'View Live',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                onTap: () {
                  Navigator.pop(context); // Close the bottom sheet
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LiveStreamScreen(
                        deviceIp: deviceIp, // Use the specific device's IP
                        httpStreamPort: DEVICE_HTTP_STREAM_PORT,
                        commandPort: DEVICE_HTTP_COMMAND_PORT,
                        // sendCommand: (command, args) => _sendCommand(deviceIp, command, args), // Removed as LiveStreamScreen will use NetworkUtils directly
                      ),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.video_library,
                    color: AppTheme.of(context).primary),
                title: const Text(
                  'View Recordings',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                onTap: () {
                  Navigator.pop(context); // Close the bottom sheet
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VideoListScreen(
                        deviceIp: deviceIp, // Pass the specific device's IP
                        commandPort:
                            DEVICE_HTTP_COMMAND_PORT, // Pass command port
                      ),
                    ),
                  );
                },
              ),
              ListTile(
                leading:
                    Icon(Icons.settings, color: AppTheme.of(context).primary),
                title: const Text(
                  'Device Setting',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                onTap: () {
                  // Navigator.pop(context); // Close the bottom sheet
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => LiveStreamScreen(
                  //       deviceIp: deviceIp, // Use the specific device's IP
                  //       httpStreamPort: DEVICE_HTTP_STREAM_PORT,
                  //       commandPort: DEVICE_HTTP_COMMAND_PORT,
                  //       // sendCommand: (command, args) => _sendCommand(deviceIp, command, args), // Removed as LiveStreamScreen will use NetworkUtils directly
                  //     ),
                  //   ),
                  // );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
