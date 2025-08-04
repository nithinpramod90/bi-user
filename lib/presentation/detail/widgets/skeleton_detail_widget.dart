import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class DetailSkeleton extends StatelessWidget {
  const DetailSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Text + Avatar
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5,
                  children: const [
                    ShimmerBox(height: 25, width: 200),
                    SizedBox(height: 8),
                    ShimmerBox(height: 20, width: 250),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        ShimmerBox(height: 20, width: 100),
                        SizedBox(width: 8),
                        ShimmerBox(height: 20, width: 100),
                      ],
                    ),
                    SizedBox(height: 8),
                    ShimmerBox(height: 20, width: 250),
                    SizedBox(height: 6),
                    ShimmerBox(height: 20, width: 250),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const ShimmerBox(
                height: 80,
                width: 80,
                shape: BoxShape.circle,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Buttons Row
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(child: ShimmerBox(height: 40)),
              SizedBox(width: 8),
              Expanded(child: ShimmerBox(height: 40)),
              SizedBox(width: 8),
              Expanded(child: ShimmerBox(height: 40)),
            ],
          ),

          const SizedBox(height: 24),

          // Food Image
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: const ShimmerBox(height: 200),
          ),

          const SizedBox(height: 24),

          const SizedBox(height: 24),

          // Food Image
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: const ShimmerBox(height: 200),
          ),
        ],
      ),
    );
  }
}

class ShimmerBox extends StatelessWidget {
  final double height;
  final double? width;
  final BoxShape shape;

  const ShimmerBox({
    super.key,
    required this.height,
    this.width,
    this.shape = BoxShape.rectangle,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey,
          shape: shape,
          borderRadius:
              shape == BoxShape.circle ? null : BorderRadius.circular(8),
        ),
      ),
    );
  }
}
