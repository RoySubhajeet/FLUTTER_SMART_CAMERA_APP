// lib/screens/video_player_screen.dart
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:EdzeSmart/utils/networkUtils.dart';
import '../core/app_theme.dart';
import 'dart:convert';

class VideoPlayerScreen extends StatefulWidget {
  final String deviceIp;
  final String fileName;
  final int commandPort;

  const VideoPlayerScreen({
    super.key,
    required this.deviceIp,
    required this.fileName,
    required this.commandPort,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  // Ensure this is NOT 'late'
  VideoPlayerController? _controller;
  bool _isLoadingStream = true; // Indicates if we are fetching URL or initializing player
  String _streamErrorMessage = ''; // Stores any error messages

  final NetworkUtils _networkUtils = NetworkUtils();

  @override
  void initState() {
    super.initState();
    _getStreamUrlAndInitializePlayer();
  }

  Future<void> _getStreamUrlAndInitializePlayer() async {
    // Start with loading state
    setState(() {
      _isLoadingStream = true;
      _streamErrorMessage = '';
    });

    // --- C++ ARGUMENT FIX HERE ---
    final command = {
      "command": "GET_STREAM_URL",
      "arguments": {"filename": widget.fileName}, // Changed 'file_name' to 'filename' based on C++ logs
    };
    // --- END C++ ARGUMENT FIX ---

    try {
      final responseBody = await _networkUtils.sendDeviceCommand(
          widget.deviceIp, command);

      if (responseBody == null) {
        // Network or HTTP error
        setState(() {
          _streamErrorMessage = 'Failed to get stream URL: No response from device.';
          _isLoadingStream = false;
          _controller = null; // Ensure controller is null on failure
        });
        return;
      }

      final Map<String, dynamic> jsonResponse = jsonDecode(responseBody);

      if (jsonResponse['status'] == 'OK' && jsonResponse.containsKey('stream_url')) {
        final String streamUrl = jsonResponse['stream_url'];
        print("streamUrl: $streamUrl");

        _controller = VideoPlayerController.network(streamUrl); // Assign the controller
        await _controller!.initialize().then((_) {
          // Player initialized successfully
          setState(() {
            _isLoadingStream = false;
          });
          _controller!.play();
        }).catchError((error) {
          // Error during video player initialization
          setState(() {
            _streamErrorMessage = 'Error initializing video player: $error';
            _isLoadingStream = false;
            _controller = null; // Set to null on init error
          });
          print('Video player initialization error: $error');
        });

      } else {
        // Response was not OK or missing stream_url from C++ app
        setState(() {
          _streamErrorMessage = jsonResponse['message'] ?? 'Unknown error getting stream URL (invalid server response).';
          _isLoadingStream = false;
          _controller = null; // Ensure controller is null on bad response
        });
        print('Server response not OK or missing stream_url: $jsonResponse');
      }
    } catch (e) {
      // General error during network call or JSON parsing
      setState(() {
        _streamErrorMessage = 'Error getting stream URL (network/parsing): $e';
        _isLoadingStream = false;
        _controller = null; // Ensure controller is null on catch
      });
      print('Error getting stream URL: $e');
    }
  }

  @override
  void dispose() {
    _controller?.dispose(); // Null-aware call to dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (_isLoadingStream) {
      // State 1: Currently loading data or initializing player
      content = const CircularProgressIndicator();
    } else if (_streamErrorMessage.isNotEmpty) {
      // State 2: An error occurred
      content = Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          _streamErrorMessage,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.red,
            fontSize: 16,
          ),
        ),
      );
    } else if (_controller != null && _controller!.value.isInitialized) {
      // State 3: Controller is ready and initialized, show video
      content = AspectRatio(
        aspectRatio: _controller!.value.aspectRatio,
        child: VideoPlayer(_controller!),
      );
    } else {
      // State 4: Fallback for any other unexpected state (e.g., controller null but no explicit error)
      content = const Text('Could not load video. Please try again.');
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.fileName,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontFamily: 'Montserrat',
          ),
        ),
        backgroundColor: AppTheme.of(context).primary,
      ),
      body: Center(
        child: content,
      ),
      floatingActionButton: (_controller != null && _controller!.value.isInitialized && !_isLoadingStream)
          ? FloatingActionButton(
        onPressed: () {
          setState(() {
            _controller!.value.isPlaying
                ? _controller!.pause()
                : _controller!.play();
          });
        },
        child: Icon(
          _controller!.value.isPlaying ? Icons.pause : Icons.play_arrow,
        ),
      )
          : null, // Hide FAB if controller is not ready
    );
  }
}