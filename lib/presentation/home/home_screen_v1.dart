import 'package:brands_info/presentation/home/home_controller.dart';
import 'package:brands_info/presentation/home/model/category_model.dart';
import 'package:brands_info/presentation/home/model/district_model.dart';
import 'package:brands_info/presentation/home/model/subcategory_model.dart';
import 'package:brands_info/presentation/home/widgets/home_skeleton_widget.dart';
import 'package:brands_info/presentation/home/widgets/image_grid_widget.dart';
import 'package:brands_info/presentation/home/widgets/best_deal_widget.dart';
import 'package:brands_info/presentation/home/widgets/business_categories_widget.dart';
import 'package:brands_info/presentation/home/widgets/carousel_slider_widget.dart';
// import 'package:brands_info/presentation/home/widgets/district_grid_widget.dart';
import 'package:brands_info/presentation/location/location_screen_v1.dart';
import 'package:brands_info/presentation/notification/notification_screen_v1.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:get/get.dart';

class HomeWidgetv1 extends StatelessWidget {
  HomeWidgetv1({super.key});

  // Initialize the controller
  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      // appBar: AppBar(
      //   elevation: 0,
      //   title: Image.asset(
      //     "assets/images/logo.png",
      //     height: 50,
      //   ),
      //   actions: [
      //     _buildIconButton(Icons.notifications),
      //   ],
      // ),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: SafeArea(
          bottom: false,
          child: Container(
            color: Colors.grey.shade100,
            padding: EdgeInsets.symmetric(
                horizontal: Get.size.shortestSide >= 600 ? 20 : 10),
            child: Obx(() {
              return Padding(
                padding: EdgeInsets.symmetric(
                    vertical: Get.size.shortestSide >= 600 ? 14 : 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      "assets/images/bi_name_logo.png",
                      height: Get.size.shortestSide >= 600 ? 25 : 20,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.to(() => LocationScreenV1());
                          },
                          child: Row(
                            children: [
                              Icon(Icons.location_on,
                                  size: Get.size.shortestSide >= 600 ? 24 : 16),
                              const SizedBox(width: 4),
                              Text(
                                homeController.appCtrl.location.value,
                                style: GoogleFonts.roboto(
                                  fontSize:
                                      Get.size.shortestSide >= 600 ? 18 : 14,
                                  fontWeight: FontWeight.bold,
                                  color: const Color.fromARGB(255, 46, 45, 45),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        _buildIconButton(Icons.notifications),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Obx(() {
            if (homeController.isLoading.value) {
              return HomeLoadingScreen(); // Show skeleton loading state
            } else if (homeController.hasError.value) {
              return _buildErrorWidget();
            } else {
              return _buildHomeContent();
            }
          }),
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 60, color: Colors.red),
          SizedBox(height: 16),
          Text(
            'Something went wrong',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(homeController.errorMessage.value),
          SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => homeController.refreshData(),
            child: Text('Try Again'),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Align(
          //   alignment: Alignment.centerRight,
          //   child: GestureDetector(
          //     onTap: () {
          //       Get.to(() => LocationScreenV1());
          //     },
          //     child: Padding(
          //       padding: EdgeInsets.only(top: 10),
          //       child: Row(
          //         mainAxisSize: MainAxisSize.min,
          //         children: [
          //           const Icon(Icons.location_on, size: 16),
          //           const SizedBox(width: 4),
          //           Text(
          //             homeController.appCtrl.location.value,
          //             style: GoogleFonts.roboto(
          //               fontSize: 14,
          //               fontWeight: FontWeight.bold,
          //               color: const Color.fromARGB(255, 46, 45, 45),
          //             ),
          //           ),
          //         ],
          //       ),
          //     ),
          //   ),
          // ),
          // SizedBox(height: 5),
          SizedBox(
            width: double.infinity,
            height: Get.size.shortestSide >= 600 ? Get.size.height * 0.15 : 100,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: Opacity(
                    opacity: 0.15,
                    child: Image.asset(
                      "assets/images/bm-4.png",
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Explore the best business close to you",
                        style: TextStyle(
                          fontSize: Get.size.shortestSide >= 600 ? 24 : 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Search Now!",
                        style: TextStyle(
                          fontSize: Get.size.shortestSide >= 600 ? 24 : 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15),

          // Show advertisements in carousel if available
          homeController.advertisements.isNotEmpty
              ? CarouselWidget(ad: homeController.advertisements)
              : SizedBox.shrink(),
          SizedBox(height: 3.h),

          // Display each section based on its title
          ...homeController.sections.map((section) {
            switch (section.title) {
              case "Popular General Cats":
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildImageGrid(_mapToCategoryModels(section.data)),
                    SizedBox(height: 20),
                  ],
                );
              case "Popular Subcategories":
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Explore Categories",
                      style: GoogleFonts.ubuntu(
                        fontSize: Get.size.shortestSide >= 600 ? 24 : 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    BusinessCategories(
                        subcategories: _mapToSubCategoryModels(section.data)),
                    SizedBox(height: 20),
                  ],
                );
              // case "Popular Cities":
              //   return Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Text(
              //         "Explore Top Cities",
              //         style: GoogleFonts.ubuntu(
              //           fontSize: 20,
              //           fontWeight: FontWeight.bold,
              //         ),
              //       ),
              //       SizedBox(height: 10),
              //       buildistrictGrid(_mapToDistrictModels(section.data)),
              //       SizedBox(height: 20),
              //     ],
              //   );
              case "Popular Products":
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Best Dealers",
                      style: GoogleFonts.ubuntu(
                        fontSize: Get.size.shortestSide >= 600 ? 16.sp : 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    buildbestdealGrid(_mapToDistrictModels(section.data)),
                    SizedBox(height: 3.h),
                  ],
                );
              default:
                return SizedBox.shrink();
            }
          }),

          SizedBox(
            height: 50,
          )
        ],
      ),
    );
  }

  List<CategoryModel> _mapToCategoryModels(List<dynamic> data) {
    return data.map((item) {
      return CategoryModel(
        title: item['title'] ?? '',
        name: item['name'] ?? '',
        image: item['image'] ?? '',
      );
    }).toList();
  }

  List<SubCategoryModel> _mapToSubCategoryModels(List<dynamic> data) {
    return data.map((item) {
      return SubCategoryModel(
        title: item['title'] ?? '',
        name: item['name'] ?? '',
      );
    }).toList();
  }

  // Convert API data to DistrictModel list
  List<DistrictModel> _mapToDistrictModels(List<dynamic> data) {
    return data.map((item) {
      return DistrictModel(
        name: item['name'] ?? '',
        image: item['image'] ?? '',
      );
    }).toList();
  }

  Widget _buildIconButton(IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Get.to(() => NotificationScreenV1());
          // Get.to(() => PSListScreen());
        },
        child: Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          child: Icon(icon, size: 24, color: Colors.black),
        ),
      ),
    );
  }
}
