import 'package:brands_info/presentation/login/login_controller.dart';
import 'package:brands_info/widgets/circular_image_widget.dart';
import 'package:brands_info/widgets/common_elevatedbutton.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class LoginWidgetV1 extends StatelessWidget {
  final AuthController controller = AuthController();

  LoginWidgetV1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            bool isMobile = constraints.maxWidth < 600;

            return Stack(
              children: [
                // Background content (optional)
                Positioned.fill(
                  child: Container(
                    color: Colors.white, // Background color
                  ),
                ),

                // Content in bottom for mobile and center for larger screens
                Align(
                  alignment:
                      isMobile ? Alignment.bottomCenter : Alignment.center,
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 400, // Max width for larger screens
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 5.h,
                          horizontal: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: CircularImageWidget(
                                size: 75,
                                imageScale: 0.5,
                              ),
                            ),
                            SizedBox(height: 3.h),
                            Text(
                              "Login to Your Account",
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
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Phone Number",
                                style: GoogleFonts.ubuntu(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                            SizedBox(height: 1.h),
                            TextField(
                              maxLength: 10,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
                              controller: controller.phoneController,
                              style: GoogleFonts.ubuntu(fontSize: 16.sp),
                              decoration: InputDecoration(
                                labelText: 'Enter your phone number',
                                labelStyle: GoogleFonts.ubuntu(fontSize: 16.sp),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
                                    width: 1.0,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                  borderSide: const BorderSide(
                                    color: Color(0xffFF750C),
                                    width: 1.0,
                                  ),
                                ),
                                counterText: "",
                                prefixText: '+91  ',
                                prefixStyle:
                                    GoogleFonts.ubuntu(fontSize: 16.sp),
                              ),
                            ),
                            SizedBox(height: 3.h),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Obx(() => Checkbox(
                                      value: controller.isChecked.value,
                                      onChanged: (newValue) {
                                        controller.isChecked.value =
                                            newValue ?? false;
                                      },
                                      activeColor: Colors.orange,
                                      side:
                                          const BorderSide(color: Colors.grey),
                                    )),
                                SizedBox(
                                  width: 3.w,
                                ),
                                Expanded(
                                  child: Wrap(
                                    children: [
                                      Text(
                                        "I agree to the ",
                                        style: TextStyle(
                                          fontSize: 15.sp,
                                          color: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.color,
                                        ),
                                      ),
                                      Text(
                                        "Terms & Conditions",
                                        style: const TextStyle(
                                          color: Colors.orange,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                      const Text(" and "),
                                      Text(
                                        "Privacy Policy",
                                        style: const TextStyle(
                                          color: Colors.orange,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 2.h),
                            SizedBox(
                              width: double.infinity,
                              height: 5.h,
                              child: LoadingButton(
                                onPressed: () => {},
                                text: 'Login',
                                isLoading: controller.isLoading,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
