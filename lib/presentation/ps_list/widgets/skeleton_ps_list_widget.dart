import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class SkeletonPsList extends StatelessWidget {
  const SkeletonPsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          // Align(
          //     alignment: Alignment.bottomRight,
          //     child: ShimmerBox(height: 20, width: 150)),
          // const SizedBox(width: 15),
          // Padding(
          //   padding: EdgeInsets.symmetric(horizontal: 5),
          //   child: Shimmer.fromColors(
          //     baseColor: Colors.grey.shade300,
          //     highlightColor: Colors.grey.shade100,
          //     child: Container(
          //       height: 40,
          //       decoration: BoxDecoration(
          //         color: Colors.grey,
          //         borderRadius: BorderRadius.circular(6),
          //       ),
          //     ),
          //   ),
          // ),
          RestaurantCardSkeleton(),
          RestaurantCardSkeleton(),
          RestaurantCardSkeleton(),
          RestaurantCardSkeleton(),
          RestaurantCardSkeleton(),
        ],
      ),
    );
  }
}

class RestaurantCardSkeleton extends StatelessWidget {
  const RestaurantCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Top Row with Image + Details
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo placeholder
              Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Right Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Restaurant name
                    // ShimmerBox(height: 20, width: 150),
                    // const SizedBox(height: 8),
                    // Rating + Verified + Assured

                    Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: Container(
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),

                    Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: Container(
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),

                    Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: Container(
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                    // Row(
                    //   children: [
                    //     ShimmerBox(height: 18, width: 50),
                    //     const SizedBox(width: 8),
                    //     ShimmerBox(height: 14, width: 50),
                    //     const SizedBox(width: 8),
                    //     ShimmerBox(height: 14, width: 50),
                    //   ],
                    // ),
                    // const SizedBox(height: 8),
                    // // Location row
                    // Row(
                    //   children: [
                    //     Icon(Icons.location_on,
                    //         size: 14, color: Colors.grey.shade400),
                    //     const SizedBox(width: 4),
                    //     ShimmerBox(height: 12, width: 100),
                    //   ],
                    // ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Tag buttons
          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Bottom buttons
          Row(
            children: const [
              Expanded(child: ShimmerBox(height: 40)),
              SizedBox(width: 12),
              Expanded(child: ShimmerBox(height: 40)),
            ],
          ),
        ],
      ),
    );
  }
}

class ShimmerBox extends StatelessWidget {
  final double height;
  final double? width;
  const ShimmerBox({super.key, required this.height, this.width});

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
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }
}
