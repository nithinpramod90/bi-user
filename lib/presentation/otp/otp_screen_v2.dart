import 'package:brands_info/presentation/otp/otp_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';

class OtpWidgetV2 extends StatelessWidget {
  final OtpController controller = OtpController();
  final String phone;

  OtpWidgetV2({
    super.key,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF2E3),
      body: Column(
        children: [
          // Top section with background and logo
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                // Background elements
                const BackgroundImage(),
                // Logo positioned properly
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        'assets/svg/logo.svg',
                        height: 40,
                      ),
                      // SizedBox(
                      //   height: Get.size.width / 3.2,
                      // )
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Bottom section with OTP form
          Expanded(
            flex: 3,
            child: BottomSection(
              phone: phone,
              controller: controller,
            ),
          ),
        ],
      ),
    );
  }
}

class BackgroundImage extends StatefulWidget {
  const BackgroundImage({super.key});

  @override
  State<BackgroundImage> createState() => _BackgroundImageState();
}

class _BackgroundImageState extends State<BackgroundImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _waveAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _waveAnimation = Tween<double>(begin: -5, end: 5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _waveAnimation,
      builder: (context, child) {
        return Stack(
          children: [
            Positioned.fill(child: Container(color: const Color(0xffFFF2E3))),
            Transform.translate(
              offset: Offset(0, _waveAnimation.value),
              child: Stack(
                children: [
                  // Curve 1
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                    top: 0,
                    right: 0,
                    child:
                        SvgPicture.asset('assets/svg/curve1.svg', width: 250),
                  ),
                  // Curve 2
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                    top: -10,
                    right: -20,
                    child: SvgPicture.asset('assets/svg/curve.svg', width: 250),
                  ),
                  // Sphere
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                    top: 100,
                    right: 140,
                    child:
                        SvgPicture.asset('assets/svg/sphere.svg', width: 100),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class BottomSection extends StatelessWidget {
  final String phone;
  final OtpController controller;

  const BottomSection({
    super.key,
    required this.phone,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Header section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'OTP Verification',
                style: GoogleFonts.ubuntu(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
                // textAlign: TextAlign.start,
              ),
              const SizedBox(height: 8),
              Text(
                'Enter the OTP sent to +91 $phone',
                style: GoogleFonts.ubuntu(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),

          // OTP Input section
          // OTP Input section
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Pinput(
                length: 6,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                defaultPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  textStyle: GoogleFonts.ubuntu(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.grey[300]!,
                      width: 1.5,
                    ),
                    color: Colors.grey[50],
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  textStyle: GoogleFonts.ubuntu(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.orange[700]!,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.orange,
                      width: 2,
                    ),
                    color: Colors.orange[50],
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
                keyboardType: TextInputType.number,
                onChanged: controller.updateOtp,
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => controller.resendOtp(phone),
                child: Text(
                  "Resend OTP",
                  style: GoogleFonts.ubuntu(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.orange,
                  ),
                ),
              ),
            ],
          ),

          // Button section
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () => controller.verifyOtp(phone),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                elevation: 3,
                shadowColor: Colors.orange.withOpacity(0.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Verify OTP",
                style: GoogleFonts.ubuntu(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
