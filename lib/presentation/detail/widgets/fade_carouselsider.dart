import 'dart:async';
import 'package:flutter/material.dart';
// import 'package:shimmer/shimmer.dart';

class FadeCarousel extends StatefulWidget {
  const FadeCarousel({super.key});

  @override
  State<FadeCarousel> createState() => _FadeCarouselState();
}

class _FadeCarouselState extends State<FadeCarousel> {
  int _currentIndex = 0;
  final List<String> _images = [
    "assets/images/cm-1.webp",
    "assets/images/cm-2.webp",
    "assets/images/cm-3.webp",
  ];

  @override
  void initState() {
    super.initState();
    // Start auto-slide
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!mounted) return;
      setState(() {
        _currentIndex = (_currentIndex + 1) % _images.length;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      width: double.infinity,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 800),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: Image.asset(
          _images[_currentIndex],
          key: ValueKey(_images[_currentIndex]),
          fit: BoxFit.cover,
          width: double.infinity,
        ),
      ),
    );
  }
}
