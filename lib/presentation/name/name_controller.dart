import 'dart:developer';

import 'package:brands_info/network/api_service.dart';
import 'package:brands_info/presentation/otp/otp_screen_v1.dart';
import 'package:brands_info/presentation/otp/otp_screen_v2.dart';
import 'package:brands_info/widgets/common_snackbar.dart';
// import 'package:brands_info/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NameController extends GetxController {
  var isLoading = false.obs;
  final namecontroller = TextEditingController();
  final ApiService apiService = Get.find<ApiService>();
  // final RxString otpError = ''.obs;
  bool validateInput() {
    // ignore: unrelated_type_equality_checks
    if (namecontroller.value == "") {
      CommonSnackbar.show(
        isError: true,
        title: "Terms Not Accepted",
        message: "Please agree to the Terms & Conditions.",
      );
      return false;
    }
    return true;
  }

  Future<void> saveName(String phone) async {
    isLoading.value = true;
    FocusManager.instance.primaryFocus?.unfocus();
    log("$phone is the phone number and ${namecontroller.text} is the name given");
    if (!validateInput()) {
      isLoading.value = false;
      return;
    }

    try {
      final response = await apiService.post('/users/signup2/', {
        'phone': phone,
        'name': namecontroller.text,
      });

      if (response.statusCode == 200) {
        final responseData = response.data;

        if (responseData['message'] == "Name Saved") {
          Get.to(() => OtpWidgetV2(phone: phone));
        } else {
          CommonSnackbar.show(
            isError: true,
            title: "Error",
            message: "Something Unexpected Occurred",
          );
        }
      } else {
        CommonSnackbar.show(
          isError: true,
          title: "Error",
          message: "Something Unexpected Occurred",
        );
      }
    } catch (e) {
      log("$e this is the error");
      CommonSnackbar.show(
        isError: true,
        title: "Error",
        message: "Something Unexpected Occurred",
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Future<void> saveName(String phone) async {
  //   isLoading.value = true;
  //   FocusManager.instance.primaryFocus?.unfocus();
  //   await Future.delayed(const Duration(seconds: 2));

  //   if (!validateInput()) return;
  //   try {
  //     final response = await apiService.post('/users/signup2/', {
  //       'phone': phone,
  //       'name': namecontroller.value,
  //     });

  //     if (response.statusCode == 200) {
  //       final responseData = response.data;
  //       if (responseData['message'] == "Name Saved") {
  //         Get.to(() => OtpWidgetV2(
  //               phone: phone,
  //               verificationId: verificationid,
  //             ));
  //       } else {
  //         CommonSnackbar.show(
  //             isError: true,
  //             title: "Error",
  //             message: "Something Unexpected Occured");
  //       }
  //     }
  //   } catch (e) {
  //     Loader.hide();

  //     CommonSnackbar.show(
  //         isError: true,
  //         title: "Error",
  //         message: "Something Unexpected Occured");
  //   } finally {
  //     isLoading.value = false;
  //     // Get.to(() => OtpWidgetV2(phone: phone));
  //   }
  // }
}
