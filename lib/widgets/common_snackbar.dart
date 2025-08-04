import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonSnackbar {
  static void show({
    required String title,
    required String message,
    required bool isError,
    int durationInSeconds = 3,
  }) {
    Get.snackbar(
      "", // Keep title empty (but space still exists)
      "",
      titleText: const SizedBox.shrink(), // 🔹 Removes the title space completely
      snackPosition: SnackPosition.TOP,
      backgroundColor: isError ? Colors.red : const Color(0xffFF750C),
      colorText: Colors.white,
      duration: Duration(seconds: durationInSeconds),
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      padding: const EdgeInsets.all(10),
      borderRadius: 4,
      maxWidth: 400,
      messageText: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // First Row: Icon + Title
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                isError ? Icons.error : Icons.check_circle,
                color: Colors.white,
                size: 24,
              ),
              const SizedBox(width: 5), // Small gap
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2), // Small gap before message

          // Second Row: Message (Aligned from Start)
          Text(
            message,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
            textAlign: TextAlign.start,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
