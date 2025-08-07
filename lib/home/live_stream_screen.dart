// live_stream_screen.dart
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'dart:convert'; // For json.encode
import 'package:EdzeSmart/utils/networkUtils.dart'; // NEW: Import NetworkUtils

class LiveStreamScreen extends StatefulWidget {
  final String deviceIp;
  final int httpStreamPort;
  final int commandPort;
  // REMOVED: final Function(String command, Map<String, dynamic> arguments) sendCommand;

  const LiveStreamScreen({
    super.key,
    required this.deviceIp,
    required this.httpStreamPort,
    required this.commandPort,
    // REMOVED: required this.sendCommand,
  });

  @override
  State<LiveStreamScreen> createState() => _LiveStreamScreenState();
}

class _LiveStreamScreenState extends State<LiveStreamScreen> {
  late final WebViewController _controller;
  bool _isStreaming = false;
  bool _isRecording = false;
  String _currentDeviceName = "EDZE Camera"; // Default, can be updated
  final NetworkUtils _networkUtils = NetworkUtils(); // NEW: Instantiate NetworkUtils

  @override
  void initState() {
    super.initState();
    _controller = WebViewController();
    _initWebView();
  }

  void _initWebView() {
    _controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            print('WebView is loading (progress: $progress%)');
          },
          onPageStarted: (String url) {
            print('Page started loading: $url');
            setState(() {
              _isStreaming = true;
            });
          },
          onPageFinished: (String url) {
            print('Page finished loading: $url');
          },
          onWebResourceError: (WebResourceError error) {
            print('Web resource error: ${error.description}');
            setState(() {
              _isStreaming = false;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error loading stream: ${error.description}')),
            );
          },
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('http://')) {
              return NavigationDecision.navigate;
            }
            return NavigationDecision.prevent;
          },
        ),
      );
  }

  // Helper method to send commands using NetworkUtils
  Future<void> _sendCommandInternal(String command, Map<String, dynamic> arguments) async {
    // The sendDeviceCommand in NetworkUtils expects commandJson (Map<String, dynamic>)
    // not separate command and arguments. We need to build that commandJson.
    final Map<String, dynamic> fullCommandJson = {
      "command": command,
      "arguments": arguments,
    };

    final String? response = await _networkUtils.sendDeviceCommand(
      widget.deviceIp,
      fullCommandJson,
    );

    if (response == null) {
      print("Command '$command' failed or returned null response.");
      // Optionally show a SnackBar or other error feedback
    } else {
      print("Command '$command' response: $response");
      // Optionally parse response if success/error status is needed
    }
  }


  Future<void> _loadStream() async {
    final streamUrl = Uri.http(
      '${widget.deviceIp}:${widget.httpStreamPort}',
      '/video.mjpeg',
    );
    print('Attempting to load stream from: $streamUrl');

    await _sendCommandInternal( // Use internal helper
      "START_HTTP_STREAMING",
      {
        "port": widget.httpStreamPort.toString(),
        "width": "640",
        "height": "480",
        "fps": "5",
      },
    );

    await Future.delayed(const Duration(seconds: 2));

    _controller.loadRequest(streamUrl);
  }

  Future<void> _stopStream() async {
    await _sendCommandInternal("STOP_HTTP_STREAMING", {}); // Use internal helper
    setState(() {
      _isStreaming = false;
    });
    _controller.loadHtmlString('<html><body><h1>Stream Stopped</h1></body></html>');
  }

  Future<void> _startRecording() async {
    await _sendCommandInternal( // Use internal helper
      "START_RECORDING_CMD",
      {
        "directory": "./flutter_recordings",
        "interval_minutes": "1",
        "max_storage_mb": "50",
        "width": "640",
        "height": "480",
        "fps": "5",
      },
    );
    setState(() {
      _isRecording = true;
    });
  }

  Future<void> _stopRecording() async {
    await _sendCommandInternal("STOP_RECORDING_CMD", {}); // Use internal helper
    setState(() {
      _isRecording = false;
    });
  }

  Future<void> _updateDeviceName() async {
    final newName = "FlutterCam_${DateTime.now().millisecondsSinceEpoch}";
    await _sendCommandInternal( // Use internal helper
      "SET_DEVICE_NAME",
      {"name": newName},
    );
    setState(() {
      _currentDeviceName = newName;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Live Stream: $_currentDeviceName'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                WebViewWidget(controller: _controller),
                if (!_isStreaming)
                  const Center(
                    child: CircularProgressIndicator(),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _isStreaming ? _stopStream : _loadStream,
                      icon: Icon(_isStreaming ? Icons.pause : Icons.play_arrow),
                      label: Text(_isStreaming ? 'Pause Stream' : 'Start Stream'),
                    ),
                    ElevatedButton.icon(
                      onPressed: _isRecording ? _stopRecording : _startRecording,
                      icon: Icon(_isRecording ? Icons.fiber_manual_record : Icons.videocam),
                      label: Text(_isRecording ? 'Stop Recording' : 'Start Recording'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isRecording ? Colors.red : Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: _updateDeviceName,
                  icon: const Icon(Icons.edit),
                  label: const Text('Update Device Name'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}