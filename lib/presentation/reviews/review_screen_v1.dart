import 'package:brands_info/presentation/detail/widgets/review_card_widget.dart';
import 'package:brands_info/presentation/reviews/review_controller.dart';
import 'package:brands_info/presentation/reviews/widget/add_review_widget.dart';
import 'package:brands_info/presentation/reviews/widget/skeleton_review_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

// class ReviewScreenV1 extends StatelessWidget {
//   final ReviewController homeController = Get.put(ReviewController());
//   ReviewScreenV1({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F6F6),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         title: Text(
//           "Reviews",
//           style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.deepOrangeAccent,
//         child: const Icon(
//           Icons.reviews,
//           color: Colors.white,
//         ),
//         onPressed: () => showReviewBottomSheet(context),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 5),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 ReviewCard(
//                   userName: "Ayesha K.",
//                   rating: 4.5,
//                   ratingText: "4.5",
//                   message:
//                       "Delicious food, well packed, and came warm. Loved the Dragon Mandhi!",
//                   imageUrls: [
//                     "assets/images/biriyani.webp",
//                   ],
//                 ),
//                 ReviewCard(
//                   userName: "Ayesha K.",
//                   rating: 4.5,
//                   ratingText: "4.5",
//                   message:
//                       "Delicious food, well packed, and came warm. Loved the Dragon Mandhi!",
//                   imageUrls: [
//                     "assets/images/biriyani.webp",
//                   ],
//                 ),
//                 ReviewCard(
//                   userName: "Ayesha K.",
//                   rating: 4.5,
//                   ratingText: "4.5",
//                   message:
//                       "Delicious food, well packed, and came warm. Loved the Dragon Mandhi!",
//                   imageUrls: [
//                     "assets/images/biriyani.webp",
//                   ],
//                 ),
//                 ReviewCard(
//                   userName: "Ayesha K.",
//                   rating: 4.5,
//                   ratingText: "4.5",
//                   message:
//                       "Delicious food, well packed, and came warm. Loved the Dragon Mandhi!",
//                   imageUrls: [
//                     "assets/images/biriyani.webp",
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

class ReviewScreenV1 extends StatefulWidget {
  final String bid;
  const ReviewScreenV1({super.key, required this.bid});

  @override
  State<ReviewScreenV1> createState() => _ReviewScreenV1State();
}

class _ReviewScreenV1State extends State<ReviewScreenV1> {
  final ReviewController controller = Get.put(ReviewController());
  @override
  void initState() {
    super.initState();
    controller.initializer(widget.bid); // Fetch using the passed bid
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Reviews",
            style:
                GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepOrangeAccent,
        child: const Icon(Icons.reviews, color: Colors.white),
        onPressed: () => {
          if (controller.appCtrl.isLoggedIn.value)
            {showReviewBottomSheet(context)}
          else
            {controller.redirect()}
        },
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const SkeletonReview();
          }

          return NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification scrollInfo) {
              if (!controller.isPaginating.value &&
                  controller.hasMore.value &&
                  scrollInfo.metrics.pixels ==
                      scrollInfo.metrics.maxScrollExtent) {
                controller.fetchReviewData(isNextPage: true);
              }
              return false;
            },
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              itemCount: controller.reviews.length +
                  (controller.isPaginating.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (index < controller.reviews.length) {
                  final r = controller.reviews[index];
                  return ReviewCard(
                    userName: r.userName,
                    rating: r.rating,
                    ratingText: r.rating.toString(),
                    message: r.review,
                    imageUrls: r.images,
                  );
                } else {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
              },
            ),
          );
        }),
      ),
    );
  }
}
