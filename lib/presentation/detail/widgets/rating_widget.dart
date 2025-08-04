import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class RatingDisplay extends StatelessWidget {
  final double rating; // e.g. 3.5
  final int totalStars;
  final String ratingText;

  const RatingDisplay({
    super.key,
    required this.rating,
    this.totalStars = 5,
    required this.ratingText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(totalStars, (index) {
          final starIndex = index + 1;
          if (rating >= starIndex) {
            return Icon(Icons.star,
                color: Colors.orange,
                size: Get.size.shortestSide >= 600 ? 22 : 18);
          } else if (rating >= starIndex - 0.5) {
            return Icon(Icons.star_half,
                color: Colors.orange,
                size: Get.size.shortestSide >= 600 ? 22 : 18);
          } else {
            return Icon(Icons.star_border,
                color: Colors.orange,
                size: Get.size.shortestSide >= 600 ? 22 : 18);
          }
        }),
        const SizedBox(width: 6),
        Text(
          ratingText,
          style: GoogleFonts.roboto(
            fontSize: Get.size.shortestSide >= 600 ? 16 : 14,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        )
      ],
    );
  }
}
