// lib/models/recorded_file.dart
import 'dart:convert';
import 'package:intl/intl.dart'; // Add intl dependency to pubspec.yaml for formatting dates

class RecordedFile {
  final String filename;
  final String path;
  final int timestampMs;
  final int sizeBytes;
  final String format;

  RecordedFile({
    required this.filename,
    required this.path,
    required this.timestampMs,
    required this.sizeBytes,
    required this.format,
  });

  factory RecordedFile.fromJson(Map<String, dynamic> json) {
    return RecordedFile(
      filename: json['filename'] as String,
      path: json['path'] as String,
      timestampMs: json['timestamp_ms'] as int,
      sizeBytes: json['size_bytes'] as int,
      format: json['format'] as String,
    );
  }

  String get formattedDate {
    final dateTime = DateTime.fromMillisecondsSinceEpoch(timestampMs);
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(dateTime);
  }

  String get formattedSize {
    if (sizeBytes < 1024) {
      return '$sizeBytes Bytes';
    } else if (sizeBytes < 1024 * 1024) {
      return '${(sizeBytes / 1024).toStringAsFixed(2)} KB';
    } else if (sizeBytes < 1024 * 1024 * 1024) {
      return '${(sizeBytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    } else {
      return '${(sizeBytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
  }
}