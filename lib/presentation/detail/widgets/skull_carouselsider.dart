import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class SkeletonImage extends StatefulWidget {
  final String imagePath;
  final double height;
  final double width;
  final BoxFit fit;

  const SkeletonImage({
    super.key,
    required this.imagePath,
    this.height = double.infinity,
    this.width = double.infinity,
    this.fit = BoxFit.cover,
  });

  @override
  State<SkeletonImage> createState() => _SkeletonImageState();
}

class _SkeletonImageState extends State<SkeletonImage> {
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();

    // Simulate image loading delay
    if (mounted) {
      setState(() {
        _isLoaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12), // customize radius here
      child: _isLoaded
          ? Image.asset(
              widget.imagePath,
              height: widget.height,
              width: widget.width,
              fit: widget.fit,
            )
          : Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(
                height: widget.height,
                width: widget.width,
                color: Colors.white,
              ),
            ),
    );
  }
}
