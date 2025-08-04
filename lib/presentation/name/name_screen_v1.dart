import 'package:brands_info/presentation/name/name_controller.dart';
import 'package:brands_info/widgets/circular_image_widget.dart';
import 'package:brands_info/widgets/common_elevatedbutton.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class NameWidgetV1 extends StatelessWidget {
  final NameController controller = NameController();
  final String phone; // Accept phone number
  NameWidgetV1({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
                boxShadow: [
                  BoxShadow(
                      color: Colors.orange,
                      spreadRadius: 0,
                      blurRadius: 2,
                      offset: Offset(0, 0))
                ],
                // border: Border.all(
                //   color: Colors.orange,
                //   width: 0.1
                // ),
                color: Theme.of(context).brightness == Brightness.dark
                    ? Color(0xFF1E1E1E) // Dark mode color
                    : Colors.white, // Light mode color,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 400, // Set max width to 400
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 5.h, horizontal: 20),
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
                          "Welcome to Brandsinfo!",
                          style: GoogleFonts.ubuntu(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          "We are excited to have you on board! Please enter your name to get started with exploring the best businesses around you.",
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
                            "Name",
                            style: GoogleFonts.ubuntu(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                        SizedBox(height: 1.h),

                        TextField(
                          maxLength: 10,
                          keyboardType: TextInputType
                              .text, // Allows both text and numbers
                          controller: controller.namecontroller,
                          style: GoogleFonts.ubuntu(fontSize: 16.sp),
                          decoration: InputDecoration(
                            labelText: 'Enter your name',
                            labelStyle: GoogleFonts.ubuntu(fontSize: 16.sp),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 1.0, // Border color & width
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: const BorderSide(
                                color: Color(0xffFF750C),
                                width: 1.0, // Focused border
                              ),
                            ),
                            counterText: "",
                          ),
                        ),

                        SizedBox(height: 3.h),

                        // Send OTP Button
                        SizedBox(
                            width: double.infinity,
                            height: 5.h,
                            child: LoadingButton(
                              onPressed: () => {},
                              text: 'Continue',
                              isLoading: controller.isLoading,
                            )),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
