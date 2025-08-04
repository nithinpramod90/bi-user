import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

/// Launches a WhatsApp chat with a predefined message.
Future<bool> openWhatsAppChat(
  String phone, {
  BuildContext? context,
  String errorMessage =
      "Could not open WhatsApp. Please ensure it is installed.",
}) async {
  const message = "Hi, I need to know more about you business";
  final encodedMessage = Uri.encodeComponent(message);

  final Uri universalUrl =
      Uri.parse("https://wa.me/$phone?text=$encodedMessage");
  final Uri nativeAndroidUrl =
      Uri.parse("whatsapp://send?phone=$phone&text=$encodedMessage");

  try {
    if (Platform.isAndroid && await canLaunchUrl(nativeAndroidUrl)) {
      return await launchUrl(nativeAndroidUrl,
          mode: LaunchMode.externalApplication);
    } else if (await canLaunchUrl(universalUrl)) {
      return await launchUrl(universalUrl,
          mode: LaunchMode.externalApplication);
    } else {
      _showSnackbar(context, errorMessage);
      return false;
    }
  } catch (e) {
    print('Error launching WhatsApp: $e');
    _showSnackbar(context, errorMessage);
    return false;
  }
}

Future<bool> launchDialer(
  String phoneNumber, {
  BuildContext? context,
  String errorMessage =
      "Could not open dialer. Please ensure you have a phone app installed.",
}) async {
  final Uri dialerUri = Uri(scheme: 'tel', path: phoneNumber);

  try {
    final canLaunch = await canLaunchUrl(dialerUri);
    print('Can launch $dialerUri: $canLaunch');

    if (canLaunch) {
      final launched = await launchUrl(
        dialerUri,
        mode: LaunchMode.externalApplication, // Critical for Realme
      );
      print('Launched dialer: $launched');
      return launched;
    } else {
      print('No app found to handle tel: scheme');
      _showSnackbar(context, errorMessage);
      return false;
    }
  } catch (e) {
    print('Error launching dialer: $e');
    _showSnackbar(context, errorMessage);
    return false;
  }
}

/// Helper function to show a snackbar if context is available.
void _showSnackbar(BuildContext? context, String message) {
  if (context != null && context.mounted) {
    Get.snackbar("Info", message);
  }
}
