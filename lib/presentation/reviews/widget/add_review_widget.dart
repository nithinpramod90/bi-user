import 'dart:developer';
import 'dart:io';

import 'package:brands_info/presentation/reviews/review_controller.dart';
import 'package:brands_info/widgets/common_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class ReviewBottomSheet extends StatefulWidget {
  const ReviewBottomSheet({super.key});

  @override
  State<ReviewBottomSheet> createState() => _ReviewBottomSheetState();
}

class _ReviewBottomSheetState extends State<ReviewBottomSheet> {
  int _rating = 0;
  final TextEditingController _reviewController = TextEditingController();
  final List<File> _selectedImages = [];
  final ImagePicker _picker = ImagePicker();
  final ReviewController controller = Get.put(ReviewController());
  bool isImage(XFile file) {
    final ext = file.name.toLowerCase();
    return ext.endsWith('.jpg') ||
        ext.endsWith('.jpeg') ||
        ext.endsWith('.png') ||
        ext.endsWith('.gif') ||
        ext.endsWith('.bmp') ||
        ext.endsWith('.webp');
  }

  Future<void> _pickImages() async {
    if (_selectedImages.length >= 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You can only select up to 3 images.")),
      );
      return;
    }

    final List<XFile> media = await _picker.pickMultipleMedia();

    final remainingSlots = 3 - _selectedImages.length;
    final selected = media.take(remainingSlots); // Limit extra selection

    setState(() {
      for (final xFile in selected) {
        if (isImage(xFile)) {
          _selectedImages.add(File(xFile.path));
        } else {
          log('Skipping non-image file: ${xFile.name}');
        }
      }
    });
  }

  void _removeImage(File image) {
    setState(() {
      _selectedImages.remove(image);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Container(
              width: 40,
              height: 5,
              margin: EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2), color: Colors.grey),
            ),
          ),
          Text(
            'Business Rating',
            style:
                GoogleFonts.roboto(fontSize: 18.0, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          Text(
            'Please take a moment to rate and review.',
            style: GoogleFonts.roboto(fontSize: 14.0, color: Colors.grey),
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return IconButton(
                icon: Icon(
                  index < _rating ? Icons.star : Icons.star_border,
                  color: Colors.orange,
                  size: 36.0,
                ),
                onPressed: () {
                  setState(() {
                    _rating = index + 1;
                  });
                },
              );
            }),
          ),
          const SizedBox(height: 16.0),
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              TextField(
                controller: _reviewController,
                decoration: InputDecoration(
                  hintText: 'Type review...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                maxLines: 3,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconButton(
                  icon: const Icon(Icons.image_outlined, color: Colors.grey),
                  onPressed: _pickImages,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          if (_selectedImages.isNotEmpty)
            SizedBox(
              height: 100,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _selectedImages.map((image) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: SizedBox(
                        width: 100,
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Image.file(
                                image,
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () => _removeImage(image),
                                child: Container(
                                  padding: const EdgeInsets.all(2.0),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.withOpacity(0.7),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 16.0,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          const SizedBox(height: 16.0),
          Obx(() {
            return SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (controller.isLoading1.value) return;
                  final reviewText = _reviewController.text.trim();

                  if (_rating == 0 || reviewText.isEmpty) {
                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   const SnackBar(
                    //       content: Text("Rating and review are required.")),
                    // );
                    CommonSnackbar.show(
                      isError: true,
                      title: "Error",
                      message: "Rating and review are required.",
                    );
                    return;
                  }

                  final success = await controller.addReview(
                    rating: _rating,
                    review: reviewText,
                    images: _selectedImages,
                  );

                  if (success) {
                    setState(() {
                      _rating = 0;
                      _reviewController.clear();
                      _selectedImages.clear();
                    });
                    // ignore: use_build_context_synchronously
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: controller.isLoading1.value
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: LoadingAnimationWidget.staggeredDotsWave(
                          color: Colors.white,
                          size: 30,
                        ),
                      )
                    : Text(
                        "Submit Review",
                      ),
              ),
            );
          })
        ],
      ),
    );
  }
}

// How to show the bottom sheet:

void showReviewBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled:
        true, // Allows the bottom sheet to be larger than half the screen
    shape: const RoundedRectangleBorder(
      // Add this shape property
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(10.0), // Adjust top-left radius
        topRight: Radius.circular(10.0), // Adjust top-right radius
      ),
    ),
    builder: (BuildContext context) {
      return SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            bottom:
                MediaQuery.of(context).viewInsets.bottom, // Adjust for keyboard
          ),
          child: const ReviewBottomSheet(),
        ),
      );
    },
  );
}

// Example of how to trigger the bottom sheet:

// class MyOrderScreen extends StatelessWidget {
//   const MyOrderScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Your Order'),
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             showReviewBottomSheet(context);
//           },
//           child: const Text('Rate Your Order'),
//         ),
//       ),
//     );
//   }
// }

  // Future<void> _pickImages() async {
  //   final List<XFile> media = await _picker.pickMultipleMedia();
  //   setState(() {
  //     for (final xFile in media) {
  //       if (isImage(xFile)) {
  //         _selectedImages.add(File(xFile.path));
  //       } else {
  //         log('Skipping non-image file: ${xFile.name}');
  //       }
  //     }
  //   });
  // }
