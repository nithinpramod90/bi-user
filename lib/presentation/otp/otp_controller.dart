import 'dart:developer';

import 'package:brands_info/bindings/api_binding.dart';
import 'package:brands_info/network/api_service.dart';
// import 'package:brands_info/presentation/Profile/profile_screen_v1.dart';
// import 'package:brands_info/presentation/home/home_screen_v1.dart';
import 'package:brands_info/utils/secure_storage.dart';
import 'package:brands_info/widgets/common_snackbar.dart';
// import 'package:brands_info/widgets/loader.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  var isLoading = false.obs;
  var otpValue = ''.obs;
  final ApiService apiService = Get.find<ApiService>();
  final appCtrl = Get.find<AppController>();

  final RxString verificationId = ''.obs;
  final RxnInt resendToken = RxnInt();

  void updateOtp(String value) {
    otpValue.value = value;
  }

  bool validateInput() {
    if (otpValue.value.length != 6) {
      CommonSnackbar.show(
        isError: true,
        title: "Error",
        message: "Please enter correct otp",
      );
      return false;
    }
    return true;
  }

  void redirect() {
    Get.back();
  }
Future<void> resendOtp(String phoneNumber) async {
  try {
    final response = await apiService.post('/users/signup1/', {
      'phone': phoneNumber,
    });

    if (response.statusCode == 200) {
      // OTP sent successfully
      print("OTP resent successfully");
      // You can show a Snackbar or any UI feedback here
    } else {
      print("Failed to resend OTP");
      // Show error using Snackbar or Dialog
    }
  } catch (e) {
    print("Error resending OTP: $e");
    // Handle network or unexpected errors
  }
}

  Future<void> verifyOtp(String phone) async {
    isLoading.value = true;
    print("fuck you");
    if (!validateInput()) return;

    try {
      final response = await apiService.post('/users/verifyotp_customers/', {
        'phone': phone,
        'otp': otpValue.value,
      });

      log("Response: ${response.data}"); // Debugging line

      if (response.statusCode == 201 && response.data != null) {
        final responseData = response.data;
        if (responseData.containsKey('sessionid')) {
          await SecureStorage.saveSession(responseData['sessionid']);
          await SecureStorage.saverefresh(responseData['refresh_token']);

          await appCtrl.setLogin(
              "yes", responseData['name'], responseData['phone']);
          int count = 0;
          Get.until((_) => count++ == 2);
          // Get.offAll(() => MainV1());
          // final args = Get.arguments as Map?;
          // log("this is the args $args");
          // if (args != null && args['redirectTo'] != null) {
          //   switch (args['redirectTo']) {
          //     case PostLoginRoute.review:
          //       Get.off(() => ReviewScreenV1()); // or pass params if needed
          //       break;
          //     case PostLoginRoute.profile:
          //       // Get.off(() => MainV1(
          //       //       initialTabIndex: 2,
          //       //     ));

          //     // case PostLoginRoute.bookmark:
          //     //   Get.offAll(() => BookmarkScreenV1());
          //     //   break;
          //     // case PostLoginRoute.enquiry:
          //     //   Get.offAll(() => EnquiryScreen());
          //     //   break;
          //     default:
          //       Get.offAll(() => MainV1());
          //   }
          // } else {
          //   Get.offAll(() => MainV1());
          // }
        } else {
          CommonSnackbar.show(
              isError: true,
              title: "Error",
              message: "Something Unexpected occured !");
        }
      } else {
        CommonSnackbar.show(
            isError: true,
            title: "Error",
            message: "Something Unexpected occured !");
      }
    } catch (e) {
      CommonSnackbar.show(
          isError: true,
          title: "Error",
          message: "Something Unexpected Occured");
    } finally {
      isLoading.value = false;
    }

    // try {
    //   final response = await apiService.post('/users/verifyotp_customers/', {
    //     'phone': phone,
    //     'otp': otpValue.value,
    //     'idToken': verificationId.value,
    //   });

    //   log("Response: ${response.data}"); // Debugging line

    //   if (response.statusCode == 201 && response.data != null) {
    //     final responseData = response.data;
    //     if (responseData["message"] == "OTP Verified" &&
    //         responseData.containsKey('sessionid')) {
    //       await SecureStorage.saveSession(responseData['sessionid']);
    //       await SecureStorage.saverefresh(responseData['refresh_token']);

    //       Get.offAll(() => MainV1());
    //     } else {
    //       CommonSnackbar.show(
    //           isError: true, title: "Error", message: "Invalid OTP");
    //     }
    //   } else {
    //     CommonSnackbar.show(
    //         isError: true,
    //         title: "Error",
    //         message: "Something Unexpected occured !");
    //   }
    // } catch (e) {
    //   CommonSnackbar.show(
    //       isError: true,
    //       title: "Error",
    //       message: "Something Unexpected Occured");
    // } finally {
    //   isLoading.value = false;
    //   // Get.offAll(() => HomeWidgetv1());
    // }
  }

//   Future<void> resendOtp({
//     required String phone,
//     required int resendToken,
//   }) async {
//     // isLoading.value = true;
//     _authService.setResetToken(resendToken);
//     try {
//       await _authService.sendOtp(
//         phone,
//         isResend: true,
//         onCodeSent: (verificationId, newToken) {
//           this.verificationId.value = verificationId;
//           this.resendToken.value = newToken;
//           CommonSnackbar.show(
//             isError: false,
//             title: "Success",
//             message: "OTP sent successfully.",
//           );
//         },
//         onError: (err) {
//           isLoading.value = false;
//           CommonSnackbar.show(
//             isError: true,
//             title: "Resend Failed",
//             message: err,
//           );
//         },
//       );
//     } catch (e) {
//       CommonSnackbar.show(
//         isError: true,
//         title: "Error",
//         message: "Failed to resend OTP. Please try again.",
//       );
//     }
//   }
// }
}
