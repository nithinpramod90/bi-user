import 'dart:developer';
import 'dart:io';

import 'package:brands_info/bindings/api_binding.dart';
import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/network/api_service.dart';
import 'package:brands_info/presentation/login/login_screen_v2.dart';
import 'package:brands_info/widgets/common_snackbar.dart';
import 'package:get/get.dart';

class ReviewController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final appCtrl = Get.find<AppController>();
  var isLoading = true.obs;
  var isPaginating = false.obs;
  var hasMore = true.obs;
  var reviews = <ReviewModel>[].obs;
  var page = 1;
  var isLoading1 = false.obs;
  var bid = ''.obs;

  void redirect() {
    Get.to(() => LoginWidgetV2());
  }

  void initializer(String val) {
    bid.value = val;
    fetchReviewData();
  }

  Future<void> fetchReviewData(
      {bool isNextPage = false, needloading = true}) async {
    try {
      if (isNextPage) {
        isPaginating(true);
        page += 1;
      } else {
        isLoading(needloading);
        page = 1;
        hasMore(true);
      }

      final response = await _apiService
          .get_u('/users/reviews/?bid=${bid.value}&page=$page');

      if (response != null &&
          response['results'] != null &&
          response['results']['data'] != null) {
        final dataList = response['results']['data'] as List;

        final List<ReviewModel> newReviews = dataList.map((item) {
          final images = (item['image'] as List)
              .map<String>((img) => "${ApiConstants.apiurl}${img['image']}")
              .toList();

          return ReviewModel(
            userName: item['user_name'],
            rating: double.tryParse(item['rating'].toString()) ?? 0,
            review: item['review'] ?? '',
            images: images,
          );
        }).toList();

        if (isNextPage) {
          reviews.addAll(newReviews);
        } else {
          reviews.value = newReviews; // swap in new list (no flicker)
        }

        // pagination check
        final isLast = response['results']['total_pages'] == page;
        hasMore(!isLast);
      }
    } catch (e) {
      log('Error fetching reviews: $e');
    } finally {
      isLoading(false);
      isPaginating(false);
    }
  }

  Future<bool> addReview({
    required int rating,
    required String review,
    required List<File> images,
  }) async {
    bool val = false;
    try {
      isLoading1(true);
      final response = await _apiService.post_u(
          '/users/reviews/add/',
          {
            'bid': bid.value,
            'rating': rating,
            'review': review,
            'images[]': images
          },
          useSession: true,
          isMultipart: true);

      if (response.statusCode == 201) {
        log("✅ Review submitted successfully");
        CommonSnackbar.show(
          isError: false,
          title: "Info",
          message: "Your review have been added successfully",
        );
        fetchReviewData(needloading: false);
        val = true;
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
      isLoading1(false);
    }
    return val;
  }
}

class ReviewModel {
  final String userName;
  final double rating;
  final String review;
  final List<String> images;

  ReviewModel({
    required this.userName,
    required this.rating,
    required this.review,
    required this.images,
  });
}
