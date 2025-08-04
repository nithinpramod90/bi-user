import 'dart:developer';

import 'package:brands_info/main.dart';
import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/presentation/detail/detail_controller.dart';
import 'package:brands_info/presentation/detail/model/business_model.dart';
import 'package:brands_info/presentation/detail/widgets/enquiry_widget.dart';
import 'package:brands_info/presentation/detail/widgets/full_screen_video.dart';
import 'package:brands_info/presentation/detail/widgets/products_widget.dart';
import 'package:brands_info/presentation/detail/widgets/rating_widget.dart';
import 'package:brands_info/presentation/detail/widgets/review_card_widget.dart';
// import 'package:brands_info/presentation/detail/widgets/review_card_widget.dart';
import 'package:brands_info/presentation/detail/widgets/skeleton_detail_widget.dart';
import 'package:brands_info/presentation/detail/widgets/video_zoomer.dart';
// import 'package:brands_info/presentation/detail/widgets/skull_carouselsider.dart';
import 'package:brands_info/presentation/reviews/review_screen_v1.dart';
import 'package:brands_info/presentation/reviews/widget/image_zoomer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Detailv2Screen extends StatefulWidget {
  final int mapId;
  const Detailv2Screen({super.key, required this.mapId});

  @override
  State<Detailv2Screen> createState() => _Detailv2ScreenState();
}

class _Detailv2ScreenState extends State<Detailv2Screen> with RouteAware {
  final BusinessDetailController controller =
      Get.put(BusinessDetailController());

  @override
  void initState() {
    super.initState();
    controller.initializer(widget.mapId);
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

  void _onLocationTap(String locationName) {
    debugPrint("Location event triggered: $locationName");
  }

  @override
  void didPopNext() {
    // Called when coming back to this screen
    log("↩️ PSScreen is visible again (via navigation)");
    final businessId = controller.business.value?.id;
    if (businessId != null) {
      controller.hasBookmarkedApi(businessId);
    }
    // controller.fetchRestaurants();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[50],
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.pop(context),
        ),
        title: null,
        centerTitle: false,
        automaticallyImplyLeading: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: DetailSkeleton());
        }

        if (controller.hasError.value) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Error: ${controller.errorMessage.value}',
                  maxLines: 5,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: controller.fetchBusinessDetails,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final business = controller.business.value;
        if (business == null) {
          return const Center(child: Text('No business data found'));
        }

        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBusinessInfoSection(business, context),
                const SizedBox(height: 15),
                // _buildImageCarousel(business),
                BusinessDetailScreen(business: controller.business.value!),
                const SizedBox(height: 20),
                _buildAboutSection(business),
                const SizedBox(height: 15),
                if (business.plan.offerpermission) ...[
                  _buildOffersSection(),
                  const SizedBox(height: 15),
                ],
                _buildProductsSection(business),
                const SizedBox(height: 15),
                _buildServicesSection(business),
                const SizedBox(height: 15),
                _buildReviewsSection(business, context),
              ],
            ),
          ),
        );
      }),
      bottomNavigationBar: Obx(() {
        final business = controller.business.value;
        return (business != null && business.plan.enquirypermission)
            ? ContactBottomTab()
            : const SizedBox.shrink();
      }),
    );
  }

  Widget _buildBusinessInfoSection(Business business, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Text(
                        "MEET",
                        style: GoogleFonts.dmSans(
                          fontSize: Get.size.shortestSide >= 600 ? 16 : 14,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF6B7280),
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        business.name,
                        style: GoogleFonts.roboto(
                          fontSize: Get.size.shortestSide >= 600 ? 26 : 24,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text.rich(
                        TextSpan(
                          text: "Business Type - ",
                          style: GoogleFonts.roboto(
                            fontSize: Get.size.shortestSide >= 600 ? 18 : 14,
                            color: const Color(0xFF6B7280),
                          ),
                          children: [
                            TextSpan(
                              text: business.businessType,
                              style: GoogleFonts.roboto(
                                fontWeight: FontWeight.w500,
                                fontSize:
                                    Get.size.shortestSide >= 600 ? 18 : 14,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 3),
                      if (business.since != null)
                        Text(
                          "Since ${business.since}",
                          style: GoogleFonts.dmSans(
                            fontSize: Get.size.shortestSide >= 600 ? 16 : 14,
                            color: const Color(0xFF6B7280),
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      const SizedBox(height: 5),
                      Row(
                        spacing: 2,
                        children: [
                          if (business.verified && business.plan.biVerification)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.asset(
                                "assets/images/verified.png",
                                height: Get.size.shortestSide >= 600 ? 16 : 12,
                                width: Get.size.shortestSide >= 600 ? 78 : 58,
                                fit: BoxFit.fitHeight,
                              ),
                            ),
                          if (business.assured && business.plan.biAssured) ...[
                            const SizedBox(width: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.asset(
                                "assets/images/assured.png",
                                height: Get.size.shortestSide >= 600 ? 16 : 12,
                                width: Get.size.shortestSide >= 600 ? 85 : 65,
                                fit: BoxFit.fitHeight,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 5),
                      RatingDisplay(
                        rating: business.rating,
                        ratingText:
                            "${business.rating} (${business.reviewRating.length} ratings)",
                      ),
                      const SizedBox(height: 3),
                      InkWell(
                        onTap: () =>
                            _onLocationTap(controller.getFullAddress()),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.location_on,
                              color: Color(0xFF6B7280),
                              size: Get.size.shortestSide >= 600 ? 22 : 15,
                            ),
                            const SizedBox(width: 4),
                            SizedBox(
                              width: Get.size.width / 1.8,
                              child: Text(
                                controller.getFullAddress(),
                                softWrap: true,
                                overflow: TextOverflow
                                    .visible, // or TextOverflow.clip
                                maxLines:
                                    2, // or remove to allow unlimited lines
                                style: GoogleFonts.roboto(
                                  color: const Color.fromARGB(255, 27, 27, 27),
                                  fontSize:
                                      Get.size.shortestSide >= 600 ? 18 : 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 3),
                      if (business.closesAt != "" &&
                          business.opensAt != "") ...[
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.access_time_filled,
                              color: controller.isBusinessOpen()
                                  ? Colors.green
                                  : Colors.red,
                              size: Get.size.shortestSide >= 600 ? 20 : 15,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              controller.isBusinessOpen() ? "Open" : "Closed",
                              style: GoogleFonts.roboto(
                                color: controller.isBusinessOpen()
                                    ? Colors.green
                                    : Colors.red,
                                fontWeight: FontWeight.w600,
                                fontSize:
                                    Get.size.shortestSide >= 600 ? 18 : 14,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              controller.isBusinessOpen()
                                  ? "Closes at ${controller.formatOpeningHours().split('-').last.trim()}"
                                  : "Opens at ${controller.formatOpeningHours().split('-').first.trim()}",
                              style: GoogleFonts.roboto(
                                color: Colors.black87,
                                fontSize:
                                    Get.size.shortestSide >= 600 ? 18 : 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: CachedNetworkImage(
                        imageUrl: '${ApiConstants.apiurl}${business.image}',
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                        placeholder: (context, url) =>
                            const CircularProgressIndicator(),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.image_not_supported),
                      ),
                    ),
                    const SizedBox(height: 15),
                    GestureDetector(
                      onTap: () {
                        log("Bookmark button clicked");
                        if (!controller.appCtrl.isLoggedIn.value) {
                          controller.redirect();
                        } else {
                          controller.bookmark(business.id);
                        }
                      },
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: Obx(() => FaIcon(
                              controller.hasBookmarked.value
                                  ? FontAwesomeIcons
                                      .solidBookmark // filled icon
                                  : FontAwesomeIcons.bookmark, // outline icon
                              color: const Color.fromARGB(255, 42, 41, 41),
                              size: 20,
                            )),
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () {
                        Share.share(
                          'Check out this business on Brandsinfo: \n ${business.siteData.link}',
                          subject: 'BrandsInfo',
                        );
                      },
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: const FaIcon(
                          FontAwesomeIcons.shareNodes,
                          color: Color.fromARGB(255, 42, 41, 41),
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(height: 10),
            Row(
              spacing: 5,
              children: [
                // ignore: unnecessary_null_comparison
                if (business.whatsappNumber.isNotEmpty ||
                    business.inchargeNumber.isNotEmpty)
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        // print(business.inchargeNumber);
                        // log("on tap is clicked");
                        controller.launchPhoneCall();
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: Get.size.shortestSide >= 600 ? 10 : 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFF16a34a),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FaIcon(
                              FontAwesomeIcons.phone,
                              size: Get.size.shortestSide >= 600 ? 20 : 16,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Call",
                              style: GoogleFonts.roboto(
                                fontSize:
                                    Get.size.shortestSide >= 600 ? 20 : 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                if (business.plan.whatsappChat == true &&
                    business.whatsappNumber.isNotEmpty)
                  Expanded(
                    child: InkWell(
                      onTap: controller.launchWhatsApp,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: Get.size.shortestSide >= 600 ? 10 : 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFdcfce7),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FaIcon(
                              FontAwesomeIcons.whatsapp,
                              size: Get.size.shortestSide >= 600 ? 20 : 16,
                              color: Color(0xFF16a353),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "WhatsApp",
                              style: GoogleFonts.roboto(
                                fontSize:
                                    Get.size.shortestSide >= 600 ? 20 : 16,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF16a353),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                if (business.latitude != "" &&
                    business.longitude != "" &&
                    business.plan.googleMap)
                  Expanded(
                    child: InkWell(
                      onTap: controller.launchMaps,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: Get.size.shortestSide >= 600 ? 10 : 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3b82f6),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FaIcon(
                              FontAwesomeIcons.locationArrow,
                              size: Get.size.shortestSide >= 600 ? 20 : 16,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Location",
                              style: GoogleFonts.roboto(
                                fontSize:
                                    Get.size.shortestSide >= 600 ? 20 : 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildImageCarousel(Business business) {
  //   final apiBase = ApiConstants.apiurl;

  //   final List<Widget> carouselItems = [];

  //   // Add first video if exists
  //   if (business.videoGallery.isNotEmpty) {
  //     final firstVideo = business.videoGallery.first;
  //     // log("$apiBase/static/${firstVideo.hlsPath} this is the url of first video");
  //     carouselItems
  //         .add(_buildVideoPlayer('$apiBase/static/${firstVideo.hlsPath}'));
  //   }

  //   // Add all images
  //   carouselItems.addAll(
  //     business.imageGallery.map((gallery) {
  //       return GestureDetector(
  //         onTap: () => showFullImage(context, '$apiBase${gallery.image}'),
  //         child: SizedBox(
  //           width: Get.size.width / 1.1,
  //           child: CachedNetworkImage(
  //             imageUrl: '$apiBase${gallery.image}',
  //             fit: BoxFit.cover,
  //             placeholder: (context, url) => const ShimmerBox(height: 200),
  //             errorWidget: (context, url, error) => const Icon(Icons.error),
  //           ),
  //         ),
  //       );
  //     }).toList(),
  //   );

  //   // Add remaining videos
  //   if (business.videoGallery.length > 1) {
  //     carouselItems.addAll(
  //       business.videoGallery
  //           .skip(1)
  //           .map((video) => _buildVideoPlayer('$apiBase${video.image}'))
  //           .toList(),
  //     );
  //   }

  //   return carouselItems.isEmpty
  //       ? const SizedBox()
  //       : Container(
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: BorderRadius.circular(5),
  //           ),
  //           child: Padding(
  //             padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
  //             child: CarouselSlider(
  //               options: _getBaseCarouselOptions(),
  //               items: carouselItems,
  //             ),
  //           ),
  //         );
  // }

  // Widget _buildVideoPlayer(String videoUrl) {
  //   return SizedBox(
  //     width: Get.size.width / 1.1,
  //     child: ClipRRect(
  //       borderRadius: BorderRadius.circular(12),
  //       child: VideoPlayerWidget(url: videoUrl),
  //     ),
  //   );
  // }

  Widget _buildAboutSection(Business business) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "About",
              style: GoogleFonts.roboto(
                fontSize: Get.size.shortestSide >= 600 ? 22 : 20,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              business.description ?? 'No description available',
              style: GoogleFonts.roboto(
                fontSize: Get.size.shortestSide >= 600 ? 18 : 16,
                color: Colors.black,
                height: 1.2,
                fontWeight: FontWeight.normal,
              ),
              overflow: TextOverflow.visible,
            ),
            const SizedBox(height: 10),
            _buildContactInfo(Icons.location_on, controller.getFullAddress()),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (business.email.isNotEmpty &&
                    business.plan.whatsappChat) ...[
                  const SizedBox(height: 10),
                  _buildContactInfo(Icons.mail, business.email),
                ],
                if (business.webLink.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  _buildContactInfo(Icons.public, business.webLink),
                ],
              ],
            ),
            const SizedBox(height: 10),
            if (business.plan.socialmediapermission) ...[
              _buildSocialMediaIcons(business),
              const SizedBox(height: 15),
            ],
            // TextButton.icon(
            //     onPressed: () => Navigator.push(
            //           context,
            //           MaterialPageRoute(
            //               builder: (context) => ReviewScreenV1(
            //                     bid: business.id.toString(),
            //                   )),
            //         ),
            //     style: TextButton.styleFrom(
            //       foregroundColor: Colors.blueAccent,
            //     ),
            //     label: Text(
            //       "Reviews",
            //       style: GoogleFonts.roboto(
            //         fontSize: Get.size.shortestSide >= 600 ? 20 : 16,
            //         fontWeight: FontWeight.w500,
            //       ),
            //     )),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfo(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon,
            color: const Color(0xFF6B7280),
            size: Get.size.shortestSide >= 600 ? 22 : 20),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text.isNotEmpty ? text : 'Not available',
            style: GoogleFonts.roboto(
              color: const Color.fromARGB(255, 27, 27, 27),
              fontSize: Get.size.shortestSide >= 600 ? 18 : 16,
            ),
            overflow: TextOverflow.visible,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialMediaIcons(Business business) {
    return Row(
      spacing: 15,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (business.facebookLink.isNotEmpty)
          InkWell(
            onTap: () => controller.launchSocialMedia('facebook'),
            child: FaIcon(
              FontAwesomeIcons.facebook,
              color: Color.fromARGB(255, 21, 128, 236),
              size: Get.size.shortestSide >= 600 ? 26 : 24,
            ),
          ),
        if (business.instagramLink.isNotEmpty)
          InkWell(
            onTap: () => controller.launchSocialMedia('instagram'),
            child: FaIcon(
              FontAwesomeIcons.instagram,
              color: Color.fromARGB(255, 245, 14, 68),
              size: Get.size.shortestSide >= 600 ? 26 : 24,
            ),
          ),
        if (business.xLink.isNotEmpty)
          InkWell(
            onTap: () => controller.launchSocialMedia('twitter'),
            child: FaIcon(
              FontAwesomeIcons.squareXTwitter,
              color: Color.fromARGB(255, 8, 8, 8),
              size: Get.size.shortestSide >= 600 ? 26 : 24,
            ),
          ),
        if (business.youtubeLink.isNotEmpty)
          InkWell(
            onTap: () => controller.launchSocialMedia('youtube'),
            child: FaIcon(
              FontAwesomeIcons.youtube,
              color: Color.fromARGB(255, 243, 6, 6),
              size: Get.size.shortestSide >= 600 ? 26 : 24,
            ),
          ),
      ],
    );
  }

  Widget _buildOffersSection() {
    return Obx(() {
      // Filter out expired offers
      final validOffers = controller.offers
          .where((offer) => offer.validUntil.isAfter(DateTime.now()))
          .toList();

      if (validOffers.isEmpty) return const SizedBox.shrink();

      return Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF9F9F9), Colors.white],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const FaIcon(
                    FontAwesomeIcons.gift,
                    color: Color(0xFF3D5AF1),
                    size: 22,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "Special Offers",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "${validOffers.length} Available",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: const Color(0xFF3D5AF1),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                "Save big with these exclusive offers",
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  color: const Color(0xFF666666),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: validOffers.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) =>
                    _buildOfferCard(validOffers[index]),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildOfferCard(Offer offer) {
    final DateTime now = DateTime.now();
    final int daysRemaining = offer.validUntil.difference(now).inDays;
    final bool isExpiringSoon = daysRemaining <= 3;

    // Format for regular display
    final String formattedDate =
        DateFormat('MMM dd, yyyy').format(offer.validUntil);

    // Expiration text based on days remaining
    String expiryText;
    if (isExpiringSoon) {
      if (daysRemaining == 0) {
        expiryText = "Hurry! Expires today";
      } else if (daysRemaining == 1) {
        expiryText = "Hurry! Expires in 1 day";
      } else {
        expiryText = "Hurry! Expires in $daysRemaining days";
      }
    } else {
      expiryText = "Valid till: $formattedDate";
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFEEEEEE)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          children: [
            if (offer.isPercent && offer.value >= 15)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF5252),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(8),
                    ),
                  ),
                  child: Text(
                    "HOT",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3D5AF1).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: FaIcon(
                          offer.isPercent
                              ? FontAwesomeIcons.tags
                              : FontAwesomeIcons.tags,
                          color: Colors.black,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              offer.isPercent
                                  ? "${offer.value.toInt()}% OFF"
                                  : "\$${offer.value.toInt()} OFF",
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                color: const Color(0xFF333333),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "On orders above \$${offer.minBillAmount.toInt()}",
                              style: GoogleFonts.roboto(
                                fontSize: 14,
                                color: const Color(0xFF555555),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1, color: Color(0xFFEEEEEE)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      FaIcon(
                        FontAwesomeIcons.clockRotateLeft,
                        color: isExpiringSoon
                            ? Colors.red
                            : const Color(0xFF777777),
                        size: 14,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        expiryText,
                        style: GoogleFonts.roboto(
                          fontSize: 13,
                          color: isExpiringSoon
                              ? Colors.red
                              : const Color(0xFF777777),
                          fontWeight: isExpiringSoon
                              ? FontWeight.w500
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsSection(Business business) {
    return Obx(() {
      if (controller.products.isEmpty ||
          business.plan.productsAndServiceVisibility == false) {
        return const SizedBox.shrink();
      }

      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Products",
                style: GoogleFonts.roboto(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  height: 2,
                ),
              ),
              SizedBox(
                height: 280,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  itemCount: controller.products.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final product = controller.products[index];
                    return ProductCard(
                      title: product.name,
                      desc: product.description,
                      price: "₹${product.price}",
                      image: product.productImages.isNotEmpty
                          ? '${ApiConstants.apiurl}${product.productImages[0].image}'
                          : 'assets/images/placeholder.png',
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildServicesSection(Business business) {
    return Obx(() {
      if (controller.services.isEmpty ||
          business.plan.productsAndServiceVisibility == false) {
        return const SizedBox.shrink();
      }

      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Services",
                style: GoogleFonts.roboto(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  height: 2,
                ),
              ),
              SizedBox(
                height: 280,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  itemCount: controller.services.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final service = controller.services[index];
                    return ProductCard(
                      title: service.name,
                      desc: service.description,
                      price: "₹${service.price}",
                      image: service.serviceImages.isNotEmpty
                          ? '${ApiConstants.apiurl}${service.serviceImages[0].image}'
                          : 'assets/images/placeholder.png',
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  // ignore: unused_element
  Widget _buildReviewsSection(Business business, BuildContext context) {
    final double rating = business.rating ?? 0.0;
    final int ratingCount = business.reviewRating.length ?? 0;

    return Container(
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Reviews and ratings",
              style: GoogleFonts.ubuntu(
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.bold,
                height: 2,
              ),
            ),
            const SizedBox(height: 8),

            // Rating row
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  rating.toStringAsFixed(1), // eg: 4.7
                  style: GoogleFonts.ubuntu(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(width: 10),
                // Stars
                Row(
                  children: List.generate(5, (index) {
                    double starValue = rating - index;
                    IconData icon;
                    if (starValue >= 1) {
                      icon = Icons.star;
                    } else if (starValue >= 0.5) {
                      icon = Icons.star_half;
                    } else {
                      icon = Icons.star_border;
                    }
                    return Icon(
                      icon,
                      color: Colors.orange,
                      size: 24,
                    );
                  }),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              "Based on $ratingCount ratings",
              style: GoogleFonts.ubuntu(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),

            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ReviewScreenV1(
                        bid: business.id.toString(),
                      ),
                    ),
                  );
                },
                child: Text(
                  "See all reviews",
                  style: GoogleFonts.roboto(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.blueAccent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // CarouselOptions _getBaseCarouselOptions({double height = 300}) {
  //   return CarouselOptions(
  //     height: height,
  //     autoPlay: true,
  //     autoPlayInterval: const Duration(seconds: 30),
  //     autoPlayAnimationDuration: const Duration(milliseconds: 800),
  //     enlargeCenterPage: true,
  //     viewportFraction: 1,
  //     aspectRatio: 16 / 9,
  //     initialPage: 0,
  //     enableInfiniteScroll: true,
  //     scrollDirection: Axis.horizontal,
  //     pauseAutoPlayOnTouch: true,
  //   );
  // }
}

// class VideoPlayerWidget extends StatefulWidget {
//   final String url;
//   const VideoPlayerWidget({super.key, required this.url});

//   @override
//   State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
// }

// class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
//   late VideoPlayerController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = VideoPlayerController.network(widget.url)
//       ..setLooping(true)
//       ..setVolume(0)
//       ..initialize().then((_) {
//         setState(() {});
//         _controller.play();
//       });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return _controller.value.isInitialized
//         ? IgnorePointer(
//             child: FittedBox(
//               fit: BoxFit.cover,
//               child: SizedBox(
//                 width: _controller.value.size.width,
//                 height: _controller.value.size.height,
//                 child: VideoPlayer(_controller),
//               ),
//             ),
//           )
//         : const Center(child: CircularProgressIndicator());
//   }
// }

class BusinessDetailScreen extends StatefulWidget {
  final Business business;

  const BusinessDetailScreen({super.key, required this.business});

  @override
  State<BusinessDetailScreen> createState() => _BusinessDetailScreenState();
}

class _BusinessDetailScreenState extends State<BusinessDetailScreen> {
  final List<VideoPlayerController> _videoControllers = [];
  // ignore: unused_field
  int _currentIndex = 0;

  Business get business => widget.business;

  @override
  void initState() {
    super.initState();
    _initVideoControllers();
  }

  void _initVideoControllers() {
    for (var video in business.videoGallery) {
      // log('${ApiConstants.apiurl}/media/${video.hlsPath}');
      final controller = VideoPlayerController.network(
          // '${ApiConstants.apiurl}/media/${video.hlsPath}',
          video.youtubeLink)
        ..setLooping(true)
        ..setVolume(0)
        ..initialize().then((_) {
          setState(() {});
        });

      _videoControllers.add(controller);
    }

    // Auto-play the first video if it's the first slide
    if (_videoControllers.isNotEmpty) {
      _videoControllers.first.play();
    }
  }

  bool _isVideoSlide(int index) {
    if (business.videoGallery.isEmpty) return false;
    if (index == 0) return true;
    final imageCount = business.imageGallery.length;
    return index > imageCount;
  }

  int _getVideoControllerIndex(int index) {
    if (index == 0) return 0;
    return index - business.imageGallery.length;
  }

  @override
  void dispose() {
    for (var controller in _videoControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _buildImageCarousel(business);
  }

  Widget _buildImageCarousel(Business business) {
    final apiBase = ApiConstants.apiurl;
    final List<Widget> carouselItems = [];

    // Add first video if exists
    if (business.videoGallery.isNotEmpty) {
      carouselItems.add(_buildYouTubePlayer(0));
    }

    // Add all images
    carouselItems.addAll(
      business.imageGallery.map((gallery) {
        return GestureDetector(
          onTap: () => showFullImage(context, '$apiBase${gallery.image}'),
          child: SizedBox(
            width: Get.size.width / 1.1,
            child: CachedNetworkImage(
              imageUrl: '$apiBase${gallery.image}',
              fit: BoxFit.cover,
              placeholder: (context, url) => const ShimmerBox(height: 200),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
          ),
        );
      }).toList(),
    );

    // Add remaining YouTube videos (if any)
    if (business.videoGallery.length > 1) {
      carouselItems.addAll(
        List.generate(
          business.videoGallery.length - 1,
          (i) => _buildYouTubePlayer(i + 1),
        ),
      );
    }

    return carouselItems.isEmpty
        ? const SizedBox()
        : Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
              child: CarouselSlider(
                options: _getBaseCarouselOptions(
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentIndex = index;
                      // No video controller logic needed anymore
                    });
                  },
                ),
                items: carouselItems,
              ),
            ),
          );
  }

  // Widget _buildVideoPlayer(VideoPlayerController controller, int indexvalue) {
  //   final videoUrl = business.videoGallery[indexvalue].youtubeLink;
  //   // '${ApiConstants.apiurl}/media/${business.videoGallery[indexvalue].hlsPath}';

  //   return SizedBox(
  //     width: Get.size.width / 1.1,
  //     child: ClipRRect(
  //       borderRadius: BorderRadius.circular(12),
  //       child: controller.value.isInitialized
  //           ? GestureDetector(
  //               onTap: () => showFullVideo(context, videoUrl),
  //               child: FittedBox(
  //                 fit: BoxFit.cover,
  //                 child: SizedBox(
  //                   width: controller.value.size.width,
  //                   height: controller.value.size.height,
  //                   child: VideoPlayer(controller),
  //                 ),
  //               ),
  //             )
  //           : const ShimmerBox(height: 300),
  //     ),
  //   );
  // }

  Widget _buildYouTubePlayer(int indexvalue) {
    final String embedUrl = business.videoGallery[indexvalue].youtubeLink;
    final String videoId = Uri.parse(embedUrl).pathSegments.last;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => YoutubeFullscreenPlayer(youtubeUrl: embedUrl),
          ),
        );
      },
      child: Container(
        width: Get.size.width / 1.1,
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.black12,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // YouTube thumbnail
              Image.network(
                YoutubePlayer.getThumbnail(videoId: videoId),
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
              const Icon(Icons.play_circle_fill, size: 64, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  CarouselOptions _getBaseCarouselOptions({
    double height = 300,
    Function(int, CarouselPageChangedReason)? onPageChanged,
  }) {
    return CarouselOptions(
      height: height,
      autoPlay: true,
      autoPlayInterval: const Duration(seconds: 10),
      autoPlayAnimationDuration: const Duration(milliseconds: 800),
      onPageChanged: onPageChanged,
      enlargeCenterPage: true,
      viewportFraction: 1,
      aspectRatio: 16 / 9,
      enableInfiniteScroll: true,
      scrollDirection: Axis.horizontal,
    );
  }
}
