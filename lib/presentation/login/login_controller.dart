import 'dart:developer';

import 'package:brands_info/network/api_service.dart';
import 'package:brands_info/presentation/name/name_screen_v2.dart';
import 'package:brands_info/presentation/otp/otp_screen_v1.dart';
import 'package:brands_info/presentation/otp/otp_screen_v2.dart';
import 'package:brands_info/widgets/common_snackbar.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final ApiService apiService = Get.find<ApiService>();
  final phoneController = TextEditingController();
  var isChecked = false.obs;
  var isLoading = false.obs;


  bool validateInput() {
    if (phoneController.text.length != 10) {
      CommonSnackbar.show(
        isError: true,
        title: "Invalid Phone",
        message: "Please enter a valid 10-digit phone number.",
      );
      return false;
    }
    if (!isChecked.value) {
      CommonSnackbar.show(
        isError: true,
        title: "Terms Not Accepted",
        message: "Please agree to the Terms & Conditions.",
      );
      return false;
    }
    return true;
  }

  Future<void> auth() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!validateInput()) return;

    isLoading.value = true;

    try {
      final response = await apiService.post('/users/signup1/', {
        'phone': phoneController.text,
      });

      if (response.statusCode == 200) {
        final responseData = response.data;

        if (responseData['exists'] == true) {
          Get.to(() => OtpWidgetV2(phone: phoneController.text));
        } else {
          Get.to(() => NameWidgetV2(
                phone: phoneController.text,
              ));
          isLoading.value = false;
        }
      } else {
        CommonSnackbar.show(
          isError: true,
          title: "Error",
          message: "Something Unexpected Occurred!",
        );
        isLoading.value = false;
      }
    } catch (e) {
      CommonSnackbar.show(
        isError: true,
        title: "Error",
        message: "Something Unexpected Occurred!",
      );
      isLoading.value = false;
    }
  }

  // Future<void> auth() async {
  //   FocusManager.instance.primaryFocus?.unfocus();
  //   if (!validateInput()) return;

  //   isLoading.value = true;
  //   otpError.value = '';

  //   try {
  //     await _authService.sendOtp(
  //       phoneController.text,
  //       onCodeSent: (id, token) async {
  //         verificationId.value = id;
  //         resendToken.value = token;

  //         final response = await apiService
  //             .post('/users/signup1/', {'phone': phoneController.text});

  //         if (response.statusCode == 200) {
  //           final responseData = response.data;
  //           if (responseData['exists'] == true) {
  //             Get.to(() => OtpWidgetV2(
  //                   phone: phoneController.text,
  //                   verificationId: verificationId.value,
  //                   resendToken: resendToken.value!,
  //                 ));
  //           } else {
  //             Get.to(() => NameWidgetV2(
  //                   phone: phoneController.text,
  //                   verficationid: verificationId.value,
  //                 ));
  //           }
  //         } else {
  //           CommonSnackbar.show(
  //             isError: true,
  //             title: "Error",
  //             message: "Something Unexpected Occurred!",
  //           );
  //         }
  //       },
  //       onError: (err) {
  //         otpError.value = err;
  //         CommonSnackbar.show(
  //           isError: true,
  //           title: "OTP Error",
  //           message: err,
  //         );
  //       },
  //     );
  //   } catch (e) {
  //     CommonSnackbar.show(
  //       isError: true,
  //       title: "Error",
  //       message: "Unexpected error",
  //     );
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  // Future<void> auth() async {
  //   FocusManager.instance.primaryFocus?.unfocus();
  //   if (!validateInput()) return;

  //   isLoading.value = true; // Start loading

  //   _authService.sendOtp(phoneController.text);
  //   // await Future.delayed(const Duration(seconds: 2));
  //   try {
  //     final response = await apiService
  //         .post('/users/signup1/', {'phone': phoneController.text});

  //     if (response.statusCode == 200) {
  //       final responseData = response.data;
  //       if (responseData['exists'] == true) {
  //         // Get.to(() => OtpWidgetV2(phone: phoneController.text));
  //       } else {
  //         // Get.to(() => NameWidgetV2(phone: phoneController.text));
  //       }
  //     } else {
  //       CommonSnackbar.show(
  //         isError: true,
  //         title: "Error",
  //         message: "Something Unexpected Occurred!",
  //       );
  //     }
  //   } catch (e) {
  //     CommonSnackbar.show(
  //       isError: true,
  //       title: "Error",
  //       message: "Something Unexpected Occurred!",
  //     );
  //   } finally {
  //     // Get.to(() => NameWidgetV2(phone: phoneController.text));
  //     isLoading.value = false; // Stop loading
  //   }
  //   // Get.to(() => NameWidgetV1(phone: phoneController.text));
  //   // isLoading.value = false;
  // }

  // Future<void> sendOtp({bool isResend = false}) async {
  //   // print("Sending OTP to: {$phoneController.text}");
  //   await _auth.verifyPhoneNumber(
  //     phoneNumber: "+91{$phoneController.text}",
  //     forceResendingToken: isResend ? 908 : null, // need to store the resend number
  //     timeout: const Duration(seconds: 60),
  //     verificationCompleted: (PhoneAuthCredential credential) async {
  //       // print("Auto verification completed.");
  //     },
  //     verificationFailed: (FirebaseAuthException e) {
  //       print("Verification Failed: ${e.code} ${e.message}");
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("Error: ${e.message}")),
  //       );
  //     },
  //     codeSent: (String verificationId, int? resendToken) async {
  //       print("Code sent! VerificationId: $verificationId");
  //       _verificationId = verificationId;
  //       _resendToken = resendToken;
  //       await controller.auth(phoneNumber, verificationId);
  //     },
  //     codeAutoRetrievalTimeout: (String verificationId) async {
  //       print("Auto-retrieval timeout.");
  //       _verificationId = verificationId;
  //     },
  //   );
  // }

//   Future<void> auth(String phone, String verificationid) async {
//     try {
//       print("api accesed login");
//       final response =
//           await apiService.post('/users/signup1/', {'phone': phone});

//       if (response.statusCode == 200) {
//         final responseData = response.data;
//         if (responseData['exists'] == true) {
//           print("object");
//           Get.to(() => OtpWidgetV2(
//                 phone: phone,
//                 verificationId: verificationid,
//               ));
//         } else {
//           Get.to(() => NameWidgetV2(
//                 phone: phone,
//                 verficationid: verificationid,
//               ));
//         }
//       } else {
//         print(response.statusCode);
//         CommonSnackbar.show(
//             isError: true,
//             title: "Error",
//             message: "Something Unexcepted Occured !");
//       }
//     } catch (e) {
//       print(e);
//       CommonSnackbar.show(
//           isError: true,
//           title: "Error",
//           message: "Something Unexcepted Occured !");
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }
}
