import 'package:brands_info/presentation/name/name_controller.dart';
import 'package:brands_info/widgets/circular_image_widget.dart';
import 'package:brands_info/widgets/common_elevatedbutton.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class NameWidgetV2 extends StatelessWidget {
  final NameController controller = NameController();
  final String phone;

  NameWidgetV2({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              color: Color(0xffFF750C), // Background color
            ),
          ),
          Align(
            alignment: Device.screenType == ScreenType.mobile
                ? Alignment.bottomCenter
                : Alignment.center,
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: 500, // Max width for larger screens
                ),
                child: Column(children: [
                  Center(
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 50, horizontal: 50),
                      child: CircularImageWidget(
                        size: 100,
                        imageScale: 0.5,
                      ),
                    ),
                  ),
                  ConstrainedBox(
                    constraints: BoxConstraints(minHeight: 400),
                    child: Container(
                      decoration: BoxDecoration(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          borderRadius: Device.screenType == ScreenType.mobile
                              ? BorderRadius.only(
                                  topLeft: Radius.circular(15),
                                  topRight: Radius.circular(15),
                                )
                              : BorderRadius.all(Radius.circular(15))),
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 50, horizontal: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Let’s Get to Know You",
                              style: GoogleFonts.nunito(
                                fontSize: Device.screenType == ScreenType.mobile
                                    ? 20.sp
                                    : 15.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              "Enter your name to personalize your experience.",
                              style: GoogleFonts.nunito(
                                fontSize: Device.screenType == ScreenType.mobile
                                    ? 15.5.sp
                                    : 12.sp,
                                fontWeight: FontWeight.normal,
                              ),
                              overflow: TextOverflow.visible,
                            ),
                            SizedBox(height: 3.h),
                            TextField(
                              maxLength: 10,
                              controller: controller.namecontroller,
                              decoration: InputDecoration(
                                  labelText: 'Name',
                                  labelStyle: GoogleFonts.nunito(
                                      fontSize:
                                          Device.screenType == ScreenType.mobile
                                              ? 16.sp
                                              : 12.sp),
                                  hintText: 'Enter your name ...',
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  counterText: "",
                                  prefixIcon: Icon(Icons.account_circle)),
                            ),
                            SizedBox(height: 3.h),
                            SizedBox(
                              width: double.infinity,
                              height: 5.h,
                              child: LoadingButton(
                                onPressed: () => controller.saveName(phone),
                                text: 'Continue',
                                isLoading: controller.isLoading,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          )
        ],
      )),
    );
  }
}
