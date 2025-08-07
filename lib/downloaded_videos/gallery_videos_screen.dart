import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';
import 'package:open_file_plus/open_file_plus.dart';
import '../core/app_theme.dart';

class GalleryVideosScreen extends StatefulWidget {
  const GalleryVideosScreen({super.key});

  @override
  State<GalleryVideosScreen> createState() => _GalleryVideosScreenState();
}

class _GalleryVideosScreenState extends State<GalleryVideosScreen> {
  List<AssetEntity> _aviVideos = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchAviVideosFromGallery();
  }

  Future<bool> _requestVideoPermission() async {
    if (Platform.isAndroid) {
      final sdkInt = (await DeviceInfoPlugin().androidInfo).version.sdkInt;

      if (sdkInt >= 33) {
        final status = await Permission.videos.request();
        return status.isGranted;
      } else {
        final status = await Permission.storage.request();
        return status.isGranted;
      }
    }

    return true; // iOS or others
  }

  Future<void> _fetchAviVideosFromGallery() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final granted = await _requestVideoPermission();
      if (!granted) {
        setState(() {
          _errorMessage = 'Permission to access videos denied. Please grant permission in settings.';
          _isLoading = false;
        });
        openAppSettings();
        return;
      }

      final albums = await PhotoManager.getAssetPathList(
        type: RequestType.video,
        hasAll: true,
      );

      if (albums.isEmpty) {
        setState(() {
          _errorMessage = 'No video albums found on device.';
          _isLoading = false;
        });
        return;
      }

      final allVideos = await albums[0].getAssetListPaged(page: 0, size: 99999);

      _aviVideos = allVideos.where((asset) {
        final title = asset.title?.toLowerCase() ?? '';
        return title.endsWith('.avi');
      }).toList();

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Error fetching gallery videos: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _openVideoExternally(AssetEntity videoAsset) async {
    try {
      final File? file = await videoAsset.file;

      if (file == null || !await file.exists()) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Video file not found on device.')),
        );
        return;
      }

      print('Opening file externally: ${file.path}');
      final result = await OpenFile.open(file.path);
      print('OpenFile result: ${result.message}');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to open video: $e')),
      );
    }
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    final h = twoDigits(duration.inHours);
    final m = twoDigits(duration.inMinutes.remainder(60));
    final s = twoDigits(duration.inSeconds.remainder(60));
    return duration.inHours > 0 ? "$h:$m:$s" : "$m:$s";
  }

  @override
  Widget build(BuildContext context) {
    final appTheme = AppTheme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Recorded Videos (Gallery)',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontFamily: 'Montserrat',
          ),
        ),
        backgroundColor: appTheme.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _fetchAviVideosFromGallery,
            tooltip: 'Refresh Videos',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
          ? _buildError(appTheme)
          : _aviVideos.isEmpty
          ? _buildEmpty(appTheme)
          : _buildGrid(appTheme),
    );
  }

  Widget _buildError(AppTheme appTheme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 60, color: Colors.red.withOpacity(0.7)),
            const SizedBox(height: 10),
            Text(
              _errorMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red, fontSize: 16),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: openAppSettings,
              icon: const Icon(Icons.settings),
              label: const Text('Open App Settings'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty(AppTheme appTheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.videocam_off_outlined, size: 80, color: appTheme.tertiary.withOpacity(0.6)),
          const SizedBox(height: 16),
          Text(
            'No AVI videos found in your gallery.',
            style: TextStyle(fontSize: 18, color: appTheme.tertiary.withOpacity(0.8)),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Downloaded videos will appear here.',
            style: TextStyle(fontSize: 14, color: appTheme.tertiary.withOpacity(0.6)),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(AppTheme appTheme) {
    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: _aviVideos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        final video = _aviVideos[index];
        return Card(
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => _openVideoExternally(video),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      FutureBuilder<Uint8List?>(
                        future: video.thumbnailDataWithSize(const ThumbnailSize(200, 200), quality: 80),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.done && snapshot.hasData) {
                            return Image.memory(snapshot.data!, fit: BoxFit.cover);
                          } else {
                            return Center(child: CircularProgressIndicator(color: appTheme.primary));
                          }
                        },
                      ),
                      Center(
                        child: Icon(Icons.play_circle_fill, color: Colors.white.withOpacity(0.7), size: 50),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: FutureBuilder<File?>(
                    future: video.file,
                    builder: (context, snapshot) {
                      final duration = Duration(milliseconds: video.duration);
                      final sizeMB = snapshot.hasData && snapshot.data != null
                          ? (snapshot.data!.lengthSync() / (1024 * 1024)).toStringAsFixed(2)
                          : "N/A";

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            video.title ?? 'Untitled Video',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: appTheme.tertiary),
                          ),
                          const SizedBox(height: 4),
                          Text('Duration: ${formatDuration(duration)}',
                              style: TextStyle(fontSize: 12, color: appTheme.tertiary.withOpacity(0.7))),
                          Text('Size: $sizeMB MB',
                              style: TextStyle(fontSize: 12, color: appTheme.tertiary.withOpacity(0.7))),
                          Text(
                            'Date: ${DateFormat('yyyy-MM-dd HH:mm').format(video.createDateTime)}',
                            style: TextStyle(fontSize: 12, color: appTheme.tertiary.withOpacity(0.7)),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
