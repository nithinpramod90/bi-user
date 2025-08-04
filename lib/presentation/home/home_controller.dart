import 'dart:developer';

import 'package:brands_info/bindings/api_binding.dart';
import 'package:brands_info/network/api_service.dart';
import 'package:brands_info/presentation/home/model/ads_model.dart';
import 'package:brands_info/presentation/home/model/section_model.dart';
import 'package:brands_info/utils/secure_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final appCtrl = Get.find<AppController>();

  // Observable variables
  var isLoading = true.obs;
  var hasError = false.obs;
  var errorMessage = ''.obs;
  var sections = <SectionModel>[].obs;
  var advertisements = <AdModel>[].obs;
  var defaultAddress = 'Tiruppur';
  var isGeoLoading = false.obs;
  Position? currentPosition;

  RxString selectedLocation = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();

    loadSavedLocation();
  }

  Future<void> getCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          appCtrl.setLocation(defaultAddress);

          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        appCtrl.setLocation(defaultAddress);

        return;
      }

      currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      await getAddressFromLatLng();
    } catch (e) {
      appCtrl.setLocation(defaultAddress);
    }
  }

  // Future<void> getAddressFromLatLng() async {
  //   try {
  //     if (currentPosition != null) {
  //       List<Placemark> placemarks = await placemarkFromCoordinates(
  //         currentPosition!.latitude,
  //         currentPosition!.longitude,
  //       );

  //       if (placemarks.isNotEmpty) {
  //         Placemark place = placemarks[0];
  //         appCtrl.setLocation(place.locality ?? defaultAddress);
  //       } else {
  //         appCtrl.setLocation(defaultAddress);
  //       }
  //     }
  //   } catch (e) {
  //     appCtrl.setLocation(defaultAddress);
  //   } finally {}
  // }

  Future<void> getAddressFromLatLng() async {
    try {
      if (currentPosition != null) {
        final response = await autoLocationPickerapi(
          currentPosition!.latitude.toString(),
          currentPosition!.longitude.toString(),
        );

        if (response != null && response.statusCode == 200) {
          final data = response.data;

          final components = data['results'][0]['components'];
          final district = components['city'] ?? components['state_district'];

          if (district != null && district.toString().isNotEmpty) {
            appCtrl.setLocation(district);
            return;
          }
        }
      }

      appCtrl.setLocation(defaultAddress);
    } catch (e) {
      log("Geo parsing error: $e");
      appCtrl.setLocation(defaultAddress);
    }
  }

  Future<void> loadSavedLocation() async {
    String? saved = await SecureStorage.getLocation();
    // If nothing was saved, default to "Tiruppur" and persist it
    if (saved == null) {
      getCurrentLocation();
    } else {
      appCtrl.location.value = saved;
    }
  }

  Future<void> fetchHomeData() async {
    try {
      isLoading(true);
      hasError(false);

      final response = await _apiService.get_u('/users/home');

      // Parse the response into your models
      if (response != null && response['sections'] != null) {
        final List<dynamic> sectionsData = response['sections'];

        // Filter out ADS section for separate handling
        var regularSections =
            sectionsData.where((section) => section['title'] != 'ADS').toList();
        var adsSection = sectionsData.firstWhere(
            (section) => section['title'] == 'ADS',
            orElse: () => null);

        // Process regular sections
        sections.value = regularSections
            .map((section) => SectionModel.fromJson(section))
            .toList();

        // Process advertisements if available
        if (adsSection != null && adsSection['data'] != null) {
          advertisements.value = List<AdModel>.from(
              adsSection['data'].map((ad) => AdModel.fromJson(ad)));
        }
      }
    } on RefreshTokenExpiredException {
      // This is the exact case we wanted to detect:
      log('🔒 Refresh session has expired—user must log in again.');
      // Optionally show a dialog or snackbar before redirect
    } catch (e) {
      hasError(true);
      errorMessage('Failed to load home data: ${e.toString()}');
      log('Error fetching home data: $e');
    } finally {
      isLoading(false);
    }
  }

  // Method to refresh data
  void refreshData() {
    fetchHomeData();
  }
}
