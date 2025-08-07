import 'package:flutter/material.dart';
// Assuming AppTheme is defined elsewhere in your project (e.g., in core/app_theme.dart)
import '../core/app_theme.dart'; // Adjust path as per your project structure

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Access your AppTheme for consistent styling
    final appTheme = AppTheme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notifications', // Clearer title for a notification screen
          style: TextStyle(
            color: Colors.white, // Assuming AppBar title is white
            fontWeight: FontWeight.w600,
            fontFamily: 'Montserrat', // Consistent with your other screens
          ),
        ),
        backgroundColor: appTheme.primary, // Use your app's primary color
        elevation: 0, // Flat app bar for a modern look
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0), // Add some padding around the content
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Center content vertically
            crossAxisAlignment: CrossAxisAlignment.center, // Center content horizontally
            children: [
              Icon(
                Icons.notifications_off_outlined, // A bell icon with a line through it
                size: 100, // Make the icon large and prominent
                color: appTheme.tertiary.withOpacity(0.6), // Muted color from your theme
              ),
              const SizedBox(height: 24), // Spacing between icon and text
              Text(
                'No notifications for now.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22, // Larger font size for prominence
                  fontWeight: FontWeight.w500, // Medium font weight
                  color: appTheme.tertiary.withOpacity(0.8), // Slightly darker muted color
                  fontFamily: 'Poppins', // A modern, readable font
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8), // Small spacing for a secondary line
              Text(
                'Check back later for updates!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16, // Smaller font size for secondary text
                  fontWeight: FontWeight.w400, // Lighter font weight
                  color: appTheme.tertiary.withOpacity(0.6), // Muted color
                  fontFamily: 'Lato', // Another readable font
                ),
              ),
              // You can add more elements here, e.g., a button to refresh or go home
            ],
          ),
        ),
      ),
    );
  }
}