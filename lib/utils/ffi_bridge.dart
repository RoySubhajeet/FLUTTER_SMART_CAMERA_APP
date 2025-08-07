// lib/ffi_bridge.dart
import 'dart:ffi';
import 'dart:io';
import 'package:ffi/ffi.dart'; // For Utf8

// Define the C function signatures
typedef GetAllFilesListC = Pointer<Utf8> Function();
typedef GetStreamUrlC = Pointer<Utf8> Function(Pointer<Utf8> filename);
// Define C-callable Dart function types
typedef GetAllFilesListDart = Pointer<Utf8> Function();
typedef GetStreamUrlDart = Pointer<Utf8> Function(Pointer<Utf8> filename);

class FFIBridge {
  static late DynamicLibrary _nativeLib;
  static late GetAllFilesListDart _getAllFilesList;
  static late GetStreamUrlDart _getStreamUrl;

  static void initialize() {
    // Adjust library name based on your OS and CMake output
    // Linux: 'libWIP.so'
    // macOS: 'libWIP.dylib'
    // Windows: 'WIP.dll'
    String libraryPath;
    if (Platform.isLinux) {
      libraryPath = 'libWIP.so';
    } else if (Platform.isMacOS) {
      libraryPath = 'libWIP.dylib';
    } else if (Platform.isWindows) {
      libraryPath = 'WIP.dll';
    } else {
      throw UnsupportedError('Unsupported platform');
    }

    // Load the native library
    _nativeLib = DynamicLibrary.open(libraryPath);

    // Look up the C functions
    _getAllFilesList = _nativeLib
        .lookup<NativeFunction<GetAllFilesListC>>('GET_ALL_FILES_LIST')
        .asFunction<GetAllFilesListDart>();

    _getStreamUrl = _nativeLib
        .lookup<NativeFunction<GetStreamUrlC>>('GET_STREAM_URL')
        .asFunction<GetStreamUrlDart>();
  }

  /// Calls C++ GET_ALL_FILES_LIST to get a JSON string of recorded files.
  static String getAllFilesList() {
    final resultPtr = _getAllFilesList();
    final jsonString = resultPtr.toDartString();
    // Remember to free the C-allocated string if your C++ side returns
    // a dynamically allocated string that needs to be freed by Dart.
    // If your C++ returns a static string or manages its own memory, this might not be needed.
    // For json-c, json_object_to_json_string_ext returns a static char*, so no free usually.
    return jsonString;
  }

  /// Calls C++ GET_STREAM_URL to get a stream URL for a specific file.
  static String getStreamUrl(String filename) {
    final filenamePtr = filename.toNativeUtf8();
    final resultPtr = _getStreamUrl(filenamePtr);
    final url = resultPtr.toDartString();
    // Free the Dart-allocated Utf8 string
    malloc.free(filenamePtr);
    // Remember to free the C-allocated string if your C++ side returns
    // a dynamically allocated string that needs to be freed by Dart.
    return url;
  }
}