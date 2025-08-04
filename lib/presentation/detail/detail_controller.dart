// business_detail_controller.dart
import 'dart:developer';

import 'package:brands_info/bindings/api_binding.dart';
import 'package:brands_info/network/api_service.dart';
import 'package:brands_info/presentation/detail/model/business_model.dart';
import 'package:brands_info/presentation/login/login_screen_v2.dart';
import 'package:brands_info/widgets/common_snackbar.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class BusinessDetailController extends GetxController {
  final ApiService _apiService = ApiService();

  // Observable variables
  final Rx<Business?> business = Rx<Business?>(null);
  final RxList<Product> products = <Product>[].obs;
  final RxList<Service> services = <Service>[].obs;
  final RxList<String> categories = <String>[].obs;
  final RxList<Offer> offers = <Offer>[].obs;

  final RxBool isLoading = true.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;

  final RxBool isLoadingBookmark = false.obs;

  final RxBool hasBookmarked = false.obs;
  final RxBool isLoadingEnquiry = false.obs;
  final appCtrl = Get.find<AppController>();
  // Selected tab index for the details page

  // Business ID to fetch
  int businessId = 0;

  void initializer(int val) {
    businessId = val;
    fetchBusinessDetails();
  }

  // Fetch business details from the API
  Future<void> fetchBusinessDetails() async {
    isLoading.value = true;
    hasError.value = false;

    try {
      final response = await _apiService
          .get_u('/users/buisnesses_na/?maping_id=$businessId');
      final businessResponse = BusinessResponse.fromJson(response);

      business.value = businessResponse.business;
      products.value = businessResponse.products;
      services.value = businessResponse.services;
      categories.value = businessResponse.dcats;
      offers.value = businessResponse.offers;

      isLoading.value = false;
      hasBookmarkedApi(response["buisness"]["id"]);
    } catch (e) {
      log("$e");
      hasError.value = true;
      errorMessage.value = e.toString();
      isLoading.value = false;
    }
  }

  // Launch WhatsApp
  Future<void> launchWhatsApp() async {
    if (business.value == null || business.value!.whatsappNumber.isEmpty) {
      return;
    }

    final whatsappUrl = 'https://wa.me/${business.value!.whatsappNumber}';
    await _launchUrl(whatsappUrl);
  }

  // Launch phone dialer
  Future<void> launchPhoneCall() async {
    if (business.value == null) return;

    final number = business.value!.inchargeNumber.isNotEmpty == true
        ? business.value!.inchargeNumber
        : business.value!.whatsappNumber;

    if (number.isEmpty) return;

    final phoneUrl = 'tel:$number';
    await _launchUrl(phoneUrl);
  }

  // Launch maps with the business location
  Future<void> launchMaps() async {
    if (business.value == null ||
        business.value!.latitude.isEmpty ||
        business.value!.longitude.isEmpty) {
      return;
    }

    final lat = business.value!.latitude;
    final lng = business.value!.longitude;
    final mapUrl = 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
    await _launchUrl(mapUrl);
  }

  // Launch the business website
  Future<void> launchWebsite() async {
    if (business.value == null || business.value!.webLink.isEmpty) {
      return;
    }

    await _launchUrl(business.value!.webLink);
  }

  // Launch social media profiles
  Future<void> launchSocialMedia(String platform) async {
    if (business.value == null) return;

    String? url;

    switch (platform) {
      case 'instagram':
        url = business.value!.instagramLink;
        break;
      case 'facebook':
        url = business.value!.facebookLink;
        break;
      case 'twitter':
        url = business.value!.xLink;
        break;
      case 'youtube':
        url = business.value!.youtubeLink;
        break;
      default:
        return;
    }

    if (url.isNotEmpty) {
      await _launchUrl(url);
    }
  }

  // Helper method to launch URLs
  Future<void> _launchUrl(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  // Format opening hours to readable format
  String formatOpeningHours() {
    if (business.value == null) return '';

    final opensAt = business.value!.opensAt!;
    final closesAt = business.value!.closesAt!;

    // Convert 24-hour format to 12-hour format
    String formatTime(String time) {
      final parts = time.split(':');
      if (parts.length < 2) return time;

      int hours = int.parse(parts[0]);
      final minutes = parts[1];
      final period = hours >= 12 ? 'PM' : 'AM';

      hours = hours % 12;
      hours = hours == 0 ? 12 : hours;

      return '$hours:$minutes $period';
    }

    return '${formatTime(opensAt)} - ${formatTime(closesAt)}';
  }

  // Check if the business is currently open
  bool isBusinessOpen() {
    if (business.value == null ||
        business.value!.opensAt == null ||
        business.value!.closesAt == null) {
      return false;
    }

    // Get current time
    final now = DateTime.now();
    final currentHour = now.hour;
    final currentMinute = now.minute;

    // Parse business hours
    final opensAt = business.value!.opensAt!.split(':');
    final closesAt = business.value!.closesAt!.split(':');

    if (opensAt.length < 2 || closesAt.length < 2) return false;

    final openHour = int.parse(opensAt[0]);
    final openMinute = int.parse(opensAt[1]);
    final closeHour = int.parse(closesAt[0]);
    final closeMinute = int.parse(closesAt[1]);

    // Convert to minutes for easier comparison
    final currentTimeInMinutes = currentHour * 60 + currentMinute;
    final openTimeInMinutes = openHour * 60 + openMinute;
    final closeTimeInMinutes = closeHour * 60 + closeMinute;

    // Check if current time is between opening and closing times
    return currentTimeInMinutes >= openTimeInMinutes &&
        currentTimeInMinutes <= closeTimeInMinutes;
  }

  // Get the full address of the business
  String getFullAddress() {
    if (business.value == null) return '';

    final b = business.value!;
    final parts = <String>[];

    if (b.buildingName.isNotEmpty) parts.add(b.buildingName);
    if (b.locality.isNotEmpty) parts.add(b.locality);
    if (b.city.isNotEmpty) parts.add(b.city);
    if (b.state.isNotEmpty) parts.add(b.state);
    if (b.pincode.isNotEmpty) parts.add(b.pincode);

    return parts.join(', ');
  }

  Future<void> hasBookmarkedApi(int bid) async {
    if (!appCtrl.isLoggedIn.value) return;
    try {
      final response =
          await _apiService.get_u('/users/check_bookmarked/?bid=$bid');

      if (response is Map && response.containsKey('Bookmarked')) {
        hasBookmarked.value = response['Bookmarked'];
      } else {
        log("Unexpected response structure: $response");
      }
    } on RefreshTokenExpiredException {
      CommonSnackbar.show(
        isError: true,
        title: "Error",
        message: "Your session is expired need to login again",
      );
    } catch (e) {
      log("Exception in hasBookmark api: $e");
    }
  }

  Future<void> bookmark(int bid) async {
    if (isLoadingBookmark.value) return;
    try {
      isLoadingBookmark(true);
      final response = await _apiService.post_u(
        '/users/groups/add-business/',
        {'bid': "$bid"},
        useSession: true,
      );

      log("📡 Status Code: ${response.statusCode}");

      if (response.statusCode == 201) {
        hasBookmarked.value = true;
      } else if (response.statusCode == 200) {
        hasBookmarked.value = false;
      } else {
        CommonSnackbar.show(
          isError: true,
          title: "Error",
          message: "Something Unexpected Occurred!",
        );
      }
    } on RefreshTokenExpiredException {
      CommonSnackbar.show(
        isError: true,
        title: "Error",
        message: "Your session is expired. Please log in again.",
      );
    } catch (e) {
      CommonSnackbar.show(
        isError: true,
        title: "Error",
        message: "Something Unexpected Occurred!",
      );
      log("❗ Error: $e");
    } finally {
      isLoadingBookmark(false);
    }
  }

  Future<void> addReview({
    required int bid,
    required String? message,
    required String mobilenumber,
    required String name,
  }) async {
    try {
      isLoadingEnquiry(true);
      final response = await _apiService.post_u(
          '/users/enquiries/',
          {
            'bid': bid,
            'message': message,
            'mobile_number': mobilenumber,
            'name': name
          },
          useSession: true);

      if (response.statusCode == 201) {
        log("✅ Enquiry submitted successfully");
        CommonSnackbar.show(
          isError: false,
          title: "Info",
          message: "Your Enquiry has been successfully send",
        );
      } else {
        CommonSnackbar.show(
          isError: true,
          title: "Error",
          message: "Something Unexpected Occurred!",
        );
      }
    } on RefreshTokenExpiredException {
      CommonSnackbar.show(
        isError: true,
        title: "Error",
        message: "Your session is expired need to login again",
      );
    } catch (e) {
      // log("⚠️ Error submitting review: $e");
      CommonSnackbar.show(
        isError: true,
        title: "Error",
        message: "Something Unexpected Occurred!",
      );
    } finally {
      isLoadingEnquiry(false);
    }
  }

  void redirect() {
    Get.to(() => LoginWidgetV2());
  }
}
