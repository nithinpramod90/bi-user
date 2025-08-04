import 'dart:developer';

import 'package:brands_info/main.dart';
import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/presentation/bookmarks/bookmark_controller.dart';
import 'package:brands_info/presentation/bookmarks/widget/bookmark_skeleton_widget.dart';
import 'package:brands_info/presentation/bookmarks/widget/each_bookmark.dart';
import 'package:brands_info/presentation/login/login_screen_v2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class BookmarkScreenV1 extends StatefulWidget {
  const BookmarkScreenV1({super.key});

  @override
  State<BookmarkScreenV1> createState() => _BookmarkScreenV1State();
}

class _BookmarkScreenV1State extends State<BookmarkScreenV1> with RouteAware {
  final UserGroupController controller = Get.put(UserGroupController());

  @override
  void initState() {
    super.initState();
    controller.initializer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Subscribe to route changes

    routeObserver.subscribe(this, ModalRoute.of(context) as PageRoute);
  }

  @override
  void dispose() {
    // Unsubscribe to avoid memory leaks
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    // Called when coming back to this screen
    log("↩️ Bookmark is visible again (via navigation)");
    controller.initializer();
    // controller.fetchRestaurants();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Bookmarked Businesses",
                style: GoogleFonts.roboto(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 3.h),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const BookmarkSkeleton();
                  }

                  if (!controller.appCtrl.isLoggedIn.value) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.lock_outline,
                              size: 48, color: Colors.grey),
                          const SizedBox(height: 12),
                          Text(
                            "You're not logged in",
                            style: GoogleFonts.roboto(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Please log in to view your bookmarks.",
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () {
                              Get.to(() => LoginWidgetV2());
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 12),
                              backgroundColor: Colors.deepOrangeAccent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              "Login",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  final businesses = controller.getAllLikedBusinesses();

                  return ListView.separated(
                    itemCount: businesses.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 15),
                    itemBuilder: (context, index) {
                      final business = businesses[index];
                      return EachBookmarkWidget(
                        imageUrl: '${ApiConstants.apiurl}${business.image}',
                        name: business.businessName,
                        location: '${business.locality}, ${business.city}',
                        mapId: business.redirectLink.id,
                      );
                    },
                  );
                }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
