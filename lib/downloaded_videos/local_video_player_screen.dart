import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:photo_manager/photo_manager.dart';
import '../core/app_theme.dart';

class LocalVideoPlayerScreen extends StatefulWidget {
  final AssetEntity videoAsset;

  const LocalVideoPlayerScreen({
    super.key,
    required this.videoAsset,
  });

  @override
  State<LocalVideoPlayerScreen> createState() => _LocalVideoPlayerScreenState();
}

class _LocalVideoPlayerScreenState extends State<LocalVideoPlayerScreen> {
  VlcPlayerController? _vlcController;
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final File? file = await widget.videoAsset.file;

      if (file == null || !await file.exists()) {
        print('File is null or doesn\'t exist.');
        setState(() {
          _errorMessage = 'Video file not found on device.';
          _isLoading = false;
        });
        return;
      }

      print('Video file path: ${file.path}');

      _vlcController = VlcPlayerController.file(
        file,
        hwAcc: HwAcc.full,
        autoInitialize: true,
        autoPlay: true,
        options: VlcPlayerOptions(),
      );

      _vlcController!.addListener(() {
        if (!mounted) return;
        final val = _vlcController!.value;

        print('VLC Listener: isInitialized=${val.isInitialized}, hasError=${val.hasError}');

        if (val.hasError) {
          setState(() {
            _errorMessage = 'VLC Error: ${val.errorDescription}';
            _isLoading = false;
          });
        } else if (val.isInitialized && _isLoading) {
          setState(() {
            _isLoading = false;
          });
        }
      });
    } catch (e) {
      print('Exception during video init: $e');
      setState(() {
        _errorMessage = 'Error initializing player: $e';
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _vlcController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appTheme = AppTheme.of(context);

    Widget content;

    if (_isLoading) {
      content = const Center(child: CircularProgressIndicator());
    } else if (_errorMessage.isNotEmpty) {
      content = Center(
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
      );
    } else if (_vlcController != null && _vlcController!.value.isInitialized) {
      content = VlcPlayer(
        controller: _vlcController!,
        aspectRatio: _vlcController!.value.aspectRatio,
        placeholder: const Center(child: CircularProgressIndicator()),
      );
    } else {
      content = const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.videoAsset.title ?? 'Local Video',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontFamily: 'Montserrat',
          ),
        ),
        backgroundColor: appTheme.primary,
      ),
      body: content,
      floatingActionButton: (_vlcController != null &&
          _vlcController!.value.isInitialized &&
          !_isLoading)
          ? FloatingActionButton(
        onPressed: () {
          setState(() {
            _vlcController!.value.isPlaying
                ? _vlcController!.pause()
                : _vlcController!.play();
          });
        },
        child: Icon(
          _vlcController!.value.isPlaying ? Icons.pause : Icons.play_arrow,
        ),
      )
          : null,
    );
  }
}
