import 'package:flutter/material.dart';
import 'package:get/get.dart' as gx;
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:sizer/sizer.dart';

class LoadingButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final gx.RxBool isLoading;

  const LoadingButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return gx.Obx(() {
      return ElevatedButton(
        onPressed: isLoading.value ? null : onPressed,
        child: isLoading.value
            ?  SizedBox(
                width: 20,
                height: 20,
                child: LoadingAnimationWidget.staggeredDotsWave(
                  color: Colors.white,
                  size: 30,
                ),
              )
            : Text(
              text,
              style: GoogleFonts.nunito(
                fontSize: Device.screenType == ScreenType.mobile ? 16.sp : 12.sp,
                fontWeight: FontWeight.bold,
              ),
              ),
      );
    });
  }
}
