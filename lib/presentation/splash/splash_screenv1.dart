import 'package:brands_info/presentation/splash/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:math' as math;

import 'package:get/get.dart';

class SplashScreenv1 extends StatelessWidget {
  SplashScreenv1({super.key});
  // ignore: unused_field
  final SplashController _controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF2E3),
      body: Stack(
        children: [
          const Positioned.fill(child: WavyBackground()),

          // Centered logo
          Center(
            child: SvgPicture.asset('assets/svg/logo.svg', height: 30),
          ),
        ],
      ),
    );
  }
}

class WavyBackground extends StatefulWidget {
  const WavyBackground({super.key});

  @override
  State<WavyBackground> createState() => _WavyBackgroundState();
}

class _WavyBackgroundState extends State<WavyBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _waveAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 1),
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

  Widget _buildWaves({required bool mirrored}) {
    return AnimatedBuilder(
      animation: _waveAnimation,
      builder: (_, __) {
        return Transform.translate(
          offset: Offset(0, _waveAnimation.value),
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..scale(mirrored ? -1.0 : 1.0, mirrored ? -1.0 : 1.0),
            child: Stack(
              children: [
                // Rotated and moved to LEFT side
                Positioned(
                  top: 0,
                  left: 0,
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(math.pi),
                    child:
                        SvgPicture.asset('assets/svg/curve1.svg', width: 250),
                  ),
                ),
                Positioned(
                  top: -10,
                  left: -30,
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(math.pi),
                    child: SvgPicture.asset('assets/svg/curve.svg', width: 250),
                  ),
                ),
                Positioned(
                  top: Get.size.height / 1.4,
                  left: 80,
                  child: SvgPicture.asset('assets/svg/sphere.svg', width: 70),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildWaves(mirrored: false), // Top-left rotated waves
        Positioned.fill(child: _buildWaves(mirrored: true)), // Bottom mirrored
      ],
    );
  }
}
