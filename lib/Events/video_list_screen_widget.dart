// lib/screens/video_list_screen.dart

import 'package:flutter/material.dart';
import 'package:EdzeSmart/utils/networkUtils.dart';
import '../core/app_theme.dart';
import '../utils/utils.dart';
import 'video_player_screen.dart';
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:http/http.dart' as http;
import 'package:image_gallery_saver/image_gallery_saver.dart'; // Make sure this import is present

class VideoListScreen extends StatefulWidget {
  final String deviceIp;
  final int commandPort;

  const VideoListScreen({
    super.key,
    required this.deviceIp,
    required this.commandPort,
  });

  @override
  State<VideoListScreen> createState() => _VideoListScreenState();
}

class _VideoListScreenState extends State<VideoListScreen> {
  List<Map<String, dynamic>> recordedFiles = [];
  bool _isLoading = true;
  String _errorMessage = '';
  final NetworkUtils _networkUtils = NetworkUtils();

  @override
  void initState() {
    super.initState();
    _fetchRecordedFiles();
  }

  Future<void> _fetchRecordedFiles() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    final command = {
      "command": "GET_ALL_FILES_LIST",
      "arguments": {},
    };

    try {
      final responseBody =
          await _networkUtils.sendDeviceCommand(widget.deviceIp, command);

      if (responseBody == null) {
        setState(() {
          _errorMessage = 'Failed to get file list from device.';
          _isLoading = false;
        });
        return;
      }

      final Map<String, dynamic> jsonResponse = jsonDecode(responseBody);

      if (jsonResponse['status'] == 'OK' && jsonResponse.containsKey('files')) {
        setState(() {
          recordedFiles =
              List<Map<String, dynamic>>.from(jsonResponse['files'] ?? []);
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage =
              jsonResponse['message'] ?? 'Unknown error fetching files.';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error: $e';
        _isLoading = false;
      });
      print('Error fetching recorded files: $e');
    }
  }

  void _streamVideo(String fileName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VideoPlayerScreen(
          deviceIp: widget.deviceIp,
          fileName: fileName,
          commandPort: widget.commandPort,
        ),
      ),
    );
  }

  Future<void> _downloadVideo(String fileName) async {

    Utils().showSnackbar(context,'Preparing to download "$fileName"...');

    PermissionStatus status;
    if (Platform.isAndroid) {
      status = await Permission.photos.request();
      if (!status.isGranted) {
        status = await Permission.storage.request();
      }
    } else if (Platform.isIOS) {
      status = await Permission.photosAddOnly.request();
      if (!status.isGranted) {
        status = await Permission.photos.request();
      }
    } else {
      status = PermissionStatus.granted;
    }

    if (!status.isGranted) {

      Utils().showErrorSnackbar(context,'Permission denied. Cannot save to gallery.', null);

      return;
    }

    String? streamUrl;
    try {
      final command = {
        "command": "GET_STREAM_URL",
        "arguments": {"filename": fileName},
      };
      final responseBody =
          await _networkUtils.sendDeviceCommand(widget.deviceIp, command);

      if (responseBody == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Failed to get stream URL for download.')),
        );
        return;
      }

      final Map<String, dynamic> jsonResponse = jsonDecode(responseBody);
      if (jsonResponse['status'] == 'OK' &&
          jsonResponse.containsKey('stream_url')) {
        streamUrl = jsonResponse['stream_url'];
      } else {

        Utils().showErrorSnackbar(context,'Server error getting stream URL: ${jsonResponse['message'] ?? "Unknown"}.', null);


        return;
      }
    } catch (e) {
      Utils().showErrorSnackbar(context,'Error getting stream URL: $e', null);

      return;
    }

    // IMPORTANT: Ensure streamUrl is not null before proceeding
    if (streamUrl == null || streamUrl.isEmpty) {
      Utils().showErrorSnackbar(context,'Stream URL is empty. Cannot download.', null);

      return;
    }

    Directory tempDir = await getTemporaryDirectory();
    final String tempFilePath = '${tempDir.path}/$fileName';
    final File tempFile = File(tempFilePath);

    try {
      // Use streamUrl! here as we've confirmed it's not null/empty above
      final response = await http.get(Uri.parse(streamUrl));

      if (response.statusCode == 200) {
        await tempFile.writeAsBytes(response.bodyBytes);
        print('File downloaded to temporary path: $tempFilePath');

        // --- THIS IS THE CRITICAL LINE. ENSURE IT MATCHES EXACTLY ---
        final result = await ImageGallerySaver.saveFile(
          tempFilePath,
          // The problematic 'is' keyword line should be REMOVED here.
          name: fileName, // This is a correct named parameter
          // androidRelativePath: "Movies/EdzeRecordings" // Uncomment if you want to use this
        );
        // --- END CRITICAL LINE ---

        if (result['isSuccess']) {

          Utils().showSuccessSnackbar(context,'"$fileName" saved to gallery!', null);
          print('File saved to gallery: $result');
        } else {
          Utils().showErrorSnackbar(context,'Failed to save "$fileName" to gallery: ${result['errorMessage'] ?? "Unknown Error"}', null);

          print('Failed to save to gallery: $result');
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  'Failed to download: Server responded with status ${response.statusCode}')),
        );
      }
    } catch (e) {

      Utils().showErrorSnackbar(context,'Download error: $e', null);

      print('Download error: $e');
    } finally {
      if (await tempFile.exists()) {
        await tempFile.delete();
        print('Temporary file deleted: $tempFilePath');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Recordings (${widget.deviceIp})',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontFamily: 'Montserrat',
          ),
        ),
        backgroundColor: AppTheme.of(context).primary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      _errorMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                      ),
                    ),
                  ),
                )
              : recordedFiles.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.videocam_off_outlined,
                            size: 80,
                            color:
                                AppTheme.of(context).tertiary.withOpacity(0.6),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No recordings found.',
                            style: TextStyle(
                              fontSize: 18,
                              color: AppTheme.of(context)
                                  .tertiary
                                  .withOpacity(0.8),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Start recording from the live view!',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppTheme.of(context)
                                  .tertiary
                                  .withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: recordedFiles.length,
                      itemBuilder: (context, index) {
                        final fileInfo = recordedFiles[index];
                        final fileName =
                            fileInfo['filename'] as String? ?? 'Unknown File';

                        return Card(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          child: ListTile(
                            leading: Icon(Icons.movie_filter,
                                color: AppTheme.of(context).primary),
                            title: Text(fileName),
                            subtitle: Text(
                                'Size: ${(fileInfo['size_bytes'] / (1024 * 1024)).toStringAsFixed(2)} MB'),
                            trailing: PopupMenuButton<String>(
                              onSelected: (String result) {
                                if (result == 'stream') {
                                  //_streamVideo(fileName);
                                } else if (result == 'download') {
                                  _downloadVideo(fileName);
                                }
                              },
                              itemBuilder: (BuildContext context) =>
                                  <PopupMenuEntry<String>>[
                                PopupMenuItem<String>(
                                  value: 'stream',
                                  child: Row(
                                    children: [
                                      Icon(Icons.play_arrow,
                                          color: AppTheme.of(context).primary),
                                      const SizedBox(width: 8),
                                      const Text('Stream Video'),
                                    ],
                                  ),
                                ),
                                PopupMenuItem<String>(
                                  value: 'download',
                                  child: Row(
                                    children: [
                                      Icon(Icons.download,
                                          color: AppTheme.of(context).primary),
                                      const SizedBox(width: 8),
                                      const Text('Download Video'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            onTap: () {
                              // Optional: You could still have a default tap action here
                            },
                          ),
                        );
                      },
                    ),
    );
  }
}
