import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';



class DownloadedVideosScreen extends StatelessWidget {
  const DownloadedVideosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DownloadedVideosScreen')),
      body: const Center(
        child: Text(
          'Welcome to the DownloadedVideosScreen!',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}