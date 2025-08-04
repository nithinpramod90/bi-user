import 'package:brands_info/presentation/name/name_controller.dart';
import 'package:brands_info/widgets/common_elevatedbutton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class NameWidgetV2 extends StatelessWidget {
  final String phone;
  const NameWidgetV2({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFF2E3),
      body: Stack(
        children: [
          // Top half background image
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: BackgroundImage(),
          ),

          // Bottom container overlapping the image
          Align(
              alignment: Alignment.bottomCenter,
              child: BottomSection(
                phone: phone,
              )),

          // Welcome text + logo positioned within top half
          Positioned(
            top: 170,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (MediaQuery.of(context).viewInsets.bottom == 0) ...[
                  SizedBox(height: Get.size.height / 4),
                  Center(
                    child: SvgPicture.asset('assets/svg/logo.svg', height: 30),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Background widget for top half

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

// Bottom input section
class BottomSection extends StatelessWidget {
  final NameController controller = Get.put(NameController());
  final String phone;
  BottomSection({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.38,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Let's Get to Know You",
            style: GoogleFonts.ubuntu(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Enter your name to personalize your experience.',
            style: GoogleFonts.ubuntu(fontSize: 14, color: Colors.grey[700]),
          ),

          SizedBox(height: 30),

          // OTP Fields
          TextFormField(
            controller: controller.namecontroller,

            decoration: InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            style: GoogleFonts.rubik(), // Apply Rubik font to the input text
            keyboardType: TextInputType.name,
          ),
          SizedBox(height: 20),

          // Generate OTP Button
          SizedBox(
            width: double.infinity,
            // height: 20,
            child: LoadingButton(
              onPressed: () => controller.saveName(phone),
              text: 'Continue',
              isLoading: controller.isLoading,
            ),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
