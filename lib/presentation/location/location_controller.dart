import 'dart:async';
import 'dart:developer';
import 'package:brands_info/bindings/api_binding.dart';
import 'package:brands_info/network/api_service.dart';
import 'package:brands_info/utils/secure_storage.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class LocationController extends GetxController {
  final ApiService apiService = Get.find<ApiService>();
  final appCtrl = Get.find<AppController>();

  RxString searchQuery = ''.obs;
  RxList<Map<String, String>> suggestions = <Map<String, String>>[].obs;
  final TextEditingController searchController = TextEditingController();
  // Timer? _debounce;

  @override
  void onInit() {
    super.onInit();

    debounce(searchQuery, (value) {
      if (value.isNotEmpty) _searchLocation(value);
    }, time: const Duration(milliseconds: 300));
  }

  void setLocation(String location) {
    SecureStorage.setLocation(location);
  }

  void updateSearchQuery(String value) {
    searchQuery.value = value;
  }

  Future<void> _searchLocation(String query) async {
    final response = await fetchMapboxLocations(query);

    if (response != null && response.statusCode == 200) {
      final data = response.data;

      log("Mapbox Response: ${response.data}");
      handleMapboxResponse(data);
    }
  }

  void handleMapboxResponse(Map<String, dynamic> data) {
    final List features = data["features"];
    List<Map<String, String>> parsed = [];

    for (var feature in features) {
      if (feature["place_name"] != null && feature["text"] != null) {
        parsed.add({"title": feature["text"], "place": feature["place_name"]});
      }
    }

    // Update suggestions with map entries
    suggestions.value = parsed;
  }

  void selectLocationFromSuggestion(String title, BuildContext context) {
    searchQuery.value = ''; // Clear input
    suggestions.clear(); // Clear suggestions
    searchController.clear();
    // Save to secure storage
    // SecureStorage.setLocation(title);
    appCtrl.setLocation(title);

    // Unfocus and dismiss keyboard
    FocusScope.of(context).unfocus();
  }
}
