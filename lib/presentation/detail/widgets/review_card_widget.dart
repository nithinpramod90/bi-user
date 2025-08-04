import 'package:brands_info/presentation/detail/widgets/rating_widget.dart';
import 'package:brands_info/presentation/reviews/widget/image_zoomer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReviewCard extends StatelessWidget {
  final String userName;
  final double rating;
  final String ratingText;
  final String message;
  final List<String> imageUrls;

  const ReviewCard({
    super.key,
    required this.userName,
    required this.rating,
    required this.ratingText,
    required this.message,
    this.imageUrls = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 1),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Name
          Text(
            userName,
            style: GoogleFonts.roboto(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          /// Rating
          RatingDisplay(
            rating: rating,
            ratingText: ratingText,
          ),

          const SizedBox(height: 10),

          /// Message
          Text(
            message,
            style: GoogleFonts.roboto(
              fontSize: 14,
              color: Colors.black87,
              height: 1.5,
            ),
          ),

          if (imageUrls.isNotEmpty) const SizedBox(height: 10),

          /// Images
          if (imageUrls.isNotEmpty)
            SizedBox(
              height: 80,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: imageUrls.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: GestureDetector(
                      onTap: () {
                        showFullImage(context, imageUrls[index]);
                      },
                      child: Image.network(
                        imageUrls[index],
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 80,
                            height: 80,
                            color: Colors.grey[200],
                            alignment: Alignment.center,
                            child: const Icon(Icons.image_not_supported,
                                color: Colors.grey),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
