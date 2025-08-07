# Winix Edze Camera App

This is a Flutter application designed to discover, connect to, and manage Winix Edze Cameras on a local network. The app allows users to view a live stream, manage recorded videos, and save them to their device's gallery.

## Features

- **SSDP Device Discovery**: Automatically finds and lists compatible Winix Edze Cameras on the same network.
- **Live Video Streaming**: Streams live video from a connected camera using an MJPEG stream.
- **Remote Command Control**: Sends commands (e.g., `GET_DEVICE_NAME`, `GET_ALL_FILES_LIST`) to the camera's C++ application via a REST API.
- **Recorded Video Management**: Lists recorded `.avi` videos stored on the camera's local storage.
- **Video Playback**: Streams recorded `.avi` files from the camera's local storage.
- **Local Video Playback**: Plays downloaded `.avi` files directly from the device's gallery using the VLC player.
- **Download to Gallery**: Downloads recorded videos from the camera and saves them to the device's public photo gallery.
- **Responsive UI**: Provides a clean and intuitive user interface for seamless device management.

## Getting Started

### Prerequisites

- A development environment with **Flutter SDK** installed.
- A physical or virtual Android/iOS device for running the app.
- A local network with a running Winix Edze Camera (the C++ application) for discovery and streaming.

### Flutter SDK Instructions

This app was developed and tested using the following Flutter SDK version:

- **Flutter Version**: 3.22.0
- **Channel**: stable
- **Framework Revision**: 5dcb86f68f
- **Dart Version**: 3.4.0
- **DevTools Version**: 2.34.3

You can download and install the Flutter SDK using the following `wget` and `tar` commands:

```
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.22.0-stable.tar.xz
tar xf flutter_linux_3.22.0-stable.tar.xz
```

### Installation and Setup

1. **Clone the repository:**

   ```
   git clone [your-repository-url]
   cd [your-repository-directory]
   ```

2. **Install dependencies:** The project relies on several packages for network communication, permissions, and media handling. Run `flutter pub get` to install them:

   ```
   flutter pub get
   ```

3. **Generate code (if applicable):** Some packages may require code generation. If so, run the following command:

   ```
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Configure platform permissions:**

   - **Android**: Ensure the necessary permissions (`READ_EXTERNAL_STORAGE`, `WRITE_EXTERNAL_STORAGE`, and `READ_MEDIA_VIDEO`) are added to `android/app/src/main/AndroidManifest.xml`.
   - **iOS**: Ensure the required privacy descriptions (`NSPhotoLibraryUsageDescription`, `NSPhotoLibraryAddUsageDescription`) are added to `ios/Runner/Info.plist`.

5. **Run the app:** Connect a device and run the application:

   ```
   flutter run
   ```

## App Usage

1. Launch the app. It will automatically begin searching for Edze Cameras on the local network.
2. Once a camera is discovered, its information will appear in a list.
3. Tap on a camera's card to reveal a menu with two options:
   - **Stream Video**: Opens a live stream view from the camera.
   - **View Recordings**: Navigates to a screen displaying a list of recorded video files on the camera's storage.
4. From the recordings list, you can select an `.avi` file to either stream it or download it to your phone's gallery.
5. Access the downloaded files from your device's gallery or a dedicated section in the app.

## Firebase Setup

This app uses Firebase. To run it locally:

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project
3. Add an Android/iOS app
4. Download `google-services.json` and place it in:

android/app/google-services.json


5. Enable required Firebase services (Auth, Firestore, etc.)

## License

This project is open-source, any distribution of the compiled application may be subject to the terms of the MIT License. Please review the licenses of all included third-party libraries for full compliance. Your custom code within this framework may have its own licensing terms.



For More **Advanced features** like  **Computer Vision** **Object Detection** etc Secure recording and stream/view from anywhere access contact info@winixtechnologies.com,
