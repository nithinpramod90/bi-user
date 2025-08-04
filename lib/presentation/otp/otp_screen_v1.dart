import 'dart:developer';

import 'package:brands_info/presentation/otp/otp_controller.dart';
import 'package:brands_info/widgets/circular_image_widget.dart';
import 'package:brands_info/widgets/common_snackbar.dart';
// import 'package:brands_info/widgets/common_elevatedbutton.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:sizer/sizer.dart';
import 'package:pinput/pinput.dart';

class OtpWidgetV1 extends StatelessWidget {
  final OtpController controller = OtpController();
  final String phone; // Accept phone number
  OtpWidgetV1({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 400, // Set max width to 400
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 30),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start, // Align content to start
                  children: [
                    Center(
                      child: CircularImageWidget(
                        size: 75,
                        imageScale: 0.5,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      "Verify your Phone Number",
                      style: GoogleFonts.ubuntu(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      "Welcome back! Please enter your phone number and verify with OTP to access your account.",
                      style: GoogleFonts.ubuntu(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.normal,
                      ),
                      overflow: TextOverflow.visible,
                    ),
                    SizedBox(height: 3.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text.rich(
                          TextSpan(
                            text: "OTP sent to ",
                            style: GoogleFonts.ubuntu(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal,
                            ),
                            children: [
                              TextSpan(
                                text: phone,
                                style: GoogleFonts.ubuntu(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.edit,
                              color: Colors.orange, size: 20.sp),
                          onPressed: () {
                            log("");
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 1.h),
                    Pinput(
                      length: 6, // OTP Length
                      defaultPinTheme: PinTheme(
                        width: 50,
                        height: 50,
                        textStyle: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey),
                        ),
                      ),
                      focusedPinTheme: PinTheme(
                        width: 50,
                        height: 50,
                        textStyle: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.orange),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: controller.updateOtp,
                    ),
                    SizedBox(height: 3.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Didn't Receive the OTP ?",
                          style: GoogleFonts.ubuntu(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        Text(
                          "Resend OTP",
                          style: GoogleFonts.ubuntu(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.blue),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Obx(() {
                      bool isOtpComplete =
                          controller.otpValue.value.length == 6;

                      return SizedBox(
                        width: double.infinity,
                        height: 5.h,
                        child: Obx(() {
                          return ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  isOtpComplete ? Colors.orange : Colors.grey,
                            ),
                            onPressed: () {
                              if (controller.isLoading.value == true) {
                                controller.verifyOtp(phone);
                              } else {
                                if (isOtpComplete == false) {
                                  CommonSnackbar.show(
                                      title: "Error",
                                      message: "Please Enter OTP",
                                      isError: true);
                                } else {}
                              }
                            },
                            child: controller.isLoading.value
                                ? SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: LoadingAnimationWidget
                                        .staggeredDotsWave(
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                  )
                                : Text("Verify OTP"),
                          );
                        }),
                      );
                    })
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
