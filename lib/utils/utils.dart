import 'dart:async';
import 'dart:io' as io;
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:html/parser.dart' as html_parser;
import '../auth/base_auth_user_provider.dart';
import '../core/app_core_widgets.dart';
import '../core/app_theme.dart';

class Utils {
  void showSnackbarAndGoPage(BuildContext context, String msg, String? screen) {
    //   void showSnackbarAndPreventNavigation(BuildContext context, String msg, String? screen) {
    // Wrap the current widget with WillPopScope
    showDialog(
      context: context,
      barrierDismissible: false, // Prevent closing by tapping outside
      builder: (context) {
        return WillPopScope(
          onWillPop: () async => false, // Block back button
          child: AlertDialog(
            title: Text('Action Required'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(Icons.thumb_up, color: Theme.of(context).primaryColor),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        msg,
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  // Close the dialog
                  Navigator.of(context).pop();

                  // Show the Snackbar
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(msg),
                      backgroundColor: Theme.of(context).primaryColor,
                    ),
                  );

                  // Navigate to the specified screen, if provided
                  if (screen != null) {
                    Navigator.of(context).pushNamed(screen);
                  }
                },
                child: Text('OK'),
              ),
            ],
          ),
        );
      },
    );
  }

  void showSuccessSnackbar(BuildContext context, String msg, String? screen) {
    final snackBar = SnackBar(
      content: Row(
        children: [
          Icon(
            Icons.thumb_up,
            color: AppTheme.of(context).tertiary,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              msg,
              style: TextStyle(color: AppTheme.of(context).secondary),
            ),
          ),
        ],
      ),
      backgroundColor: AppTheme.of(context).primary,
      duration: Duration(days: 365),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      action: SnackBarAction(
        textColor: Colors.black,
        label: 'OK',
        onPressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();

          // Delayed navigation to ensure the SnackBar is hidden
          /*if (screen != null) {
            context.pushNamed(screen);
          }*/
        },
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void showSnackbar(BuildContext context, String msg) {
    final snackBar = SnackBar(
      content: Row(
        children: [
          SizedBox(width: 8),
          Expanded(
            child: Text(
              msg,
              style: TextStyle(color: AppTheme.of(context).secondary),
            ),
          ),
        ],
      ),
      backgroundColor: AppTheme.of(context).primary,
      duration: const Duration(seconds: 5), // Auto dismiss after 5 seconds
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void showErrorSnackbar(BuildContext context, String msg, String? screen) {
    final snackBar = SnackBar(
      content: Row(
        children: [
          Icon(
            Icons.thumb_down,
            color: Colors.red,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              msg,
              style: TextStyle(color: AppTheme.of(context).primary),
            ),
          ),
        ],
      ),
      backgroundColor: Colors.white,
      duration: Duration(days: 365),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      action: SnackBarAction(
        label: 'OK',
        onPressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();

          // Delayed navigation to ensure the SnackBar is hidden
          /*if (screen != null) {
            context.pushNamed(screen);
          }*/
        },
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  Future<bool> requestCameraPermission(BuildContext context) async {
    // Request camera permission
    var status = await Permission.camera.request();

    // Check the permission status
    if (status == PermissionStatus.granted) {
      // Permission granted, you can now use the camera
      print('Camera permission granted');
      return true;
    } else {
      // Permission denied
      print('Camera permission denied');
      showPermissionDeniedDialog(context);
      return false;
    }
  }

  void showPermissionDeniedDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Permission Denied'),
          content: Text('Camera permission is required to use the camera.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Future<String> getDeviceInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo;
    IosDeviceInfo iosInfo;
    String modelInfo = "Unknown";

    try {
      if (io.Platform.isAndroid) {
        androidInfo = await deviceInfo.androidInfo;

        modelInfo = androidInfo.model;
      } else if (io.Platform.isIOS) {
        iosInfo = await deviceInfo.iosInfo;

        modelInfo = iosInfo.model!;
      }
    } catch (e) {
      print('Error getting device information: $e');
    }
    return modelInfo;
  }

  Future<void> sendEmail(String email, String subject, String text) async {
    /*try {
      final HttpsCallable callable = FirebaseFunctions.instance.httpsCallable('sendEmail');
      final results = await callable.call(<String, dynamic>{
        'email': email,
        'subject': subject,
        'text': text,
      });

      print('Email sent successfully: ${results.data}');
    } catch (e) {*/
    print('Error sending email: ');
    //}
  }

  void triggerEmailSending() async {
    final String recipientEmail = 'recipient@example.com';
    final String subject = 'Test Email';
    final String body = 'This is a test email from Flutter app.';

    await sendEmail(recipientEmail, subject, body);
  }

  void showAlertDialog(BuildContext context, String message, String title) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Future<void> showEmailVerificationDialog(
      BuildContext context,
      BaseAuthUser user,
      String title,
      String message,
      String image,
      bool showLoginAction,
      bool showSignupAction) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0)),
            actions: [
              if (showLoginAction == true)
                ButtonWidget(
                  onPressed: () async {
                    await user.sendEmailVerification();
                    Navigator.of(context).pop();
                    Future.delayed(Duration(milliseconds: 500));
                    await Utils().showEmailVerificationDialog(
                        context,
                        user,
                        'Email Verification mail sent successfully',
                        'Check your spam or trash folder in your mail if the confirmation mail is not received in inbox folder.',
                        'assets/images/mail_sent.svg',
                        false,
                        true);
                  },
                  text: 'Re-send confirmation mail',
                  options: ButtonOptions(
                    width: 190,
                    height: 50,
                    padding: EdgeInsetsDirectional.fromSTEB(12, 13, 12, 13),
                    iconPadding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                    color: AppTheme.of(context).quaternary,
                    textStyle:
                        AppTheme.of(context).titleMedium.override(
                              fontFamily: 'Outfit',
                              color: Colors.white,
                              fontSize: 13.0,
                              fontWeight: FontWeight.w600,
                            ),
                    elevation: 3,
                    borderSide: BorderSide(
                      color: Colors.transparent,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              if (showSignupAction == true)
                ButtonWidget(
                  onPressed: () async {
                    Navigator.of(context).pop();
                  },
                  text: 'OK',
                  options: ButtonOptions(
                    width: 190,
                    height: 50,
                    padding: EdgeInsetsDirectional.fromSTEB(12, 13, 12, 13),
                    iconPadding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                    color: AppTheme.of(context).quaternary,
                    textStyle:
                        AppTheme.of(context).titleMedium.override(
                              fontFamily: 'Outfit',
                              color: Colors.white,
                              fontSize: 13.0,
                              fontWeight: FontWeight.w600,
                            ),
                    elevation: 3,
                    borderSide: BorderSide(
                      color: Colors.transparent,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
            ],
            actionsAlignment: MainAxisAlignment.center,
            content: Container(
              height: MediaQuery.of(context).size.height * 0.38,
              width: MediaQuery.of(context).size.width * 0.35,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(image),
                    SizedBox(
                      height: 16.0,
                    ),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 16.0,
                    ),
                    Text(
                      message,
                      style: TextStyle(fontSize: 14.0),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          child: Container(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 20),
                Text("Please wait..."),
              ],
            ),
          ),
        );
      },
    );
  }

  stopLoadingDialog(BuildContext context) {
    Navigator.of(context).pop();
  }

  String? extractImageUrl(String htmlContent) {
    final document = html_parser.parse(htmlContent);
    final imgTags = document.getElementsByTagName('img');
    if (imgTags.isNotEmpty && imgTags.first.attributes.containsKey('src')) {
      return imgTags.first.attributes['src'];
    }
    // final imgTag =  document.getElementsByTagName('img').firstWhere(
    //       (element) => element.attributes.containsKey('src'),
    //     orElse: () => null
    // );
    // Get the 'src' attribute if an <img> tag is found
    return null;
  }
  String? extractIpAddress(String? url) {
    if (url == null || url.isEmpty) {
      return null;
    }
    try {
      // Attempt to parse as a URI
      final Uri? uri = Uri.tryParse(url);
      if (uri != null && uri.host.isNotEmpty) {
        return uri.host;
      }
      // If it's not a full URL but just an IP, return it directly
      // This regex matches common IPv4 patterns.
      final RegExp ipRegex = RegExp(r'\b(?:\d{1,3}\.){3}\d{1,3}\b');
      final Match? match = ipRegex.firstMatch(url);
      if (match != null) {
        return match.group(0);
      }
    } catch (e) {
      // Handle parsing errors if necessary
      print('Error parsing URL for IP: $e');
    }
    return null; // Return null if IP cannot be extracted
  }
}
