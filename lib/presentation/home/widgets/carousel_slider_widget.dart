import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/presentation/home/model/ads_model.dart';
import 'package:brands_info/presentation/home/widgets/image_shimmer_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CarouselWidget extends StatefulWidget {
  final List<AdModel> ad;
  const CarouselWidget({super.key, required this.ad});

  @override
  ImageCarouselState createState() => ImageCarouselState();
}

class ImageCarouselState extends State<CarouselWidget> {
  CarouselSliderController buttonCarouselController =
      CarouselSliderController();
  var currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        CarouselSlider(
          carouselController: buttonCarouselController,
          options: CarouselOptions(
            aspectRatio: Get.size.shortestSide >= 600 ? 3 : 2.35,
            enlargeCenterPage: true,
            enableInfiniteScroll: true,
            viewportFraction: 1,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
          items: widget.ad.map((each) {
            return ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: ShimmerImage(
                    imageUrl: '${ApiConstants.apiurl}${each.banner}'));
          }).toList(),
        ),
        if (widget.ad.length > 1) ...[
          // Left Arrow
          Positioned(
            left: 10,
            child: Container(
              width: 30,
              height: 50,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 66, 65, 65).withOpacity(1),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Center(
                child: IconButton(
                  icon:
                      Icon(Icons.arrow_back_ios, size: 20, color: Colors.white),
                  onPressed: () {
                    buttonCarouselController.previousPage();
                  },
                ),
              ),
            ),
          ),

          // Right Arrow
          Positioned(
            right: 10,
            child: Container(
              width: 30,
              height: 50,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 66, 65, 65).withOpacity(1),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Center(
                child: IconButton(
                  icon: Icon(Icons.arrow_forward_ios,
                      size: 20, color: Colors.white),
                  onPressed: () {
                    buttonCarouselController.nextPage();
                  },
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
