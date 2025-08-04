// restaurant_controller.dart
import 'dart:developer';

import 'package:brands_info/bindings/api_binding.dart';
import 'package:brands_info/network/api_service.dart';
import 'package:brands_info/presentation/ps_list/model/ps_list_model.dart';
import 'package:get/get.dart';

class RestaurantController extends GetxController {
  final ApiService _apiService = ApiService();
  final appCtrl = Get.find<AppController>();
  
  // Existing observables
  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var restaurants = <RestaurantModel>[].obs;
  var searchQuery = "".obs;
  var errorMessage = "".obs;

  var page = 1.obs;
  var hasMore = false.obs;
  var isPaginating = false.obs;

  // New sectioned observables
  final RxList<RestaurantModel> exactMatches = <RestaurantModel>[].obs;
  final RxList<RestaurantModel> relatedMatches = <RestaurantModel>[].obs;
  final RxList<RestaurantModel> others = <RestaurantModel>[].obs;
  
  // Store the original PsListModel for section access
  PsListModel? _currentPsListModel;

  // Filter states
  var filterAll = true.obs;
  var filterOpenNow = false.obs;
  var filterTopRated = false.obs;
  var filterVerified = false.obs;
  var filterAssured = false.obs;

  bool locationChanged = false;

  @override
  void onInit() {
    super.onInit();

    ever(appCtrl.location, (String location) {
      locationChanged = true;
      isLoading1.value = true;
    });
  }

  void locationChangeCallback() async {
    if (!locationChanged) return;
    locationChanged = false;
    await fetchRestaurants(removelodaing: true);
  }

  Future<void> fetchRestaurants({removelodaing = false}) async {
    if (isLoading.value || searchQuery.value.isEmpty) {
      return;
    }

    isLoading.value = true;
    page.value = 1; // Reset page for new search
    errorMessage("");

    if (removelodaing) isLoading1(false);
    
    try {
      // Build query parameters based on filters
      String endpoint =
          "/users/esearch/?q=${searchQuery.value}&location=${appCtrl.location.value}&page=${page.value}";

      // Add filters to query
      if (!filterAll.value) {
        if (filterVerified.value) endpoint += "&verified=True";
        if (filterAssured.value) endpoint += "&assured=True";
        if (filterTopRated.value) endpoint += "&rated_high=True";
        if (filterOpenNow.value) endpoint += "&open_now=True";
      }

      final response = await _apiService.get_u(endpoint);

      if (response is Map<String, dynamic>) {
        // Parse the response as PsListModel
        _currentPsListModel = PsListModel.fromJson(response);

        // Update sectioned lists
        exactMatches.value = _currentPsListModel!.exactMatches
            .map((business) => RestaurantModel.fromBusiness(business))
            .toList();
            
        relatedMatches.value = _currentPsListModel!.relatedMatches
            .map((business) => RestaurantModel.fromBusiness(business))
            .toList();
            
        others.value = _currentPsListModel!.others
            .map((business) => RestaurantModel.fromBusiness(business))
            .toList();

        // Update combined list for backward compatibility
        restaurants.value = [
          ...exactMatches,
          ...relatedMatches,
          ...others,
        ];

        // Update pagination logic - check if we have enough results to suggest more pages
        final totalResults = exactMatches.length + relatedMatches.length + others.length;
        hasMore.value = totalResults >= 10; // Assuming 10+ results suggest more pages available
      } else {
        // Clear all lists if no valid response
        exactMatches.clear();
        relatedMatches.clear();
        others.clear();
        restaurants.clear();
        hasMore.value = false;
      }

    } on RefreshTokenExpiredException {
      // Handle token expiration
      rethrow;
    } catch (e) {
      log("Error fetching restaurants: $e");
      errorMessage.value = "Failed to load data. Please try again.";
      
      // Clear all lists on error
      exactMatches.clear();
      relatedMatches.clear();
      others.clear();
      restaurants.clear();
      hasMore.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> paginatefetchRestaurants() async {
    if (isPaginating.value || searchQuery.value.isEmpty || !hasMore.value) {
      return;
    }
    
    isPaginating.value = true;
    page.value = page.value + 1;
    errorMessage("");

    try {
      // Build query parameters based on filters
      String endpoint =
          "/users/esearch/?q=${searchQuery.value}&location=${appCtrl.location.value}&page=${page.value}";

      // Add filters to query
      if (!filterAll.value) {
        if (filterVerified.value) endpoint += "&verified=True";
        if (filterAssured.value) endpoint += "&assured=True";
        if (filterTopRated.value) endpoint += "&rated_high=True";
        if (filterOpenNow.value) endpoint += "&open_now=True";
      }

      final response = await _apiService.get_u(endpoint);

      if (response is Map<String, dynamic>) {
        // Parse the response as PsListModel
        final newPsListModel = PsListModel.fromJson(response);

        // Create new results from the response
        final newExactMatches = newPsListModel.exactMatches
            .map((business) => RestaurantModel.fromBusiness(business))
            .toList();
        final newRelatedMatches = newPsListModel.relatedMatches
            .map((business) => RestaurantModel.fromBusiness(business))
            .toList();
        final newOthers = newPsListModel.others
            .map((business) => RestaurantModel.fromBusiness(business))
            .toList();

        // Append to sectioned lists
        exactMatches.addAll(newExactMatches);
        relatedMatches.addAll(newRelatedMatches);
        others.addAll(newOthers);

        // Update combined list
        restaurants.addAll([
          ...newExactMatches,
          ...newRelatedMatches,
          ...newOthers,
        ]);

        // Check if there are more results
        final totalNewResults = newExactMatches.length + 
                               newRelatedMatches.length + 
                               newOthers.length;
        hasMore.value = totalNewResults >= 10; // Adjust based on your pagination logic
      } else {
        log("No response from the API request after pagination");
        hasMore.value = false;
      }

    } on RefreshTokenExpiredException {
      // Handle token expiration
      rethrow;
    } catch (e) {
      log("Error in pagination: $e");
      hasMore.value = false;
    } finally {
      isPaginating.value = false;
    }
  }

  void updateSearch(String query) {
    searchQuery.value = Uri.encodeComponent(query);
    page.value = 1; // Reset page for new search
    
    // Clear sectioned data
    exactMatches.clear();
    relatedMatches.clear();
    others.clear();
    
    fetchRestaurants();
  }

  void toggleFilter(String filter) {
    bool shouldRefetch = true;

    switch (filter) {
      case 'All':
        // If All is already selected, do nothing
        if (filterAll.value) {
          shouldRefetch = false;
        } else {
          filterAll.value = true;
          filterOpenNow.value = false;
          filterTopRated.value = false;
          filterVerified.value = false;
          filterAssured.value = false;
        }
        break;
      case 'Open Now':
        filterAll.value = false;
        // Toggle the current state
        filterOpenNow.value = !filterOpenNow.value;
        break;
      case 'Top Rated':
        filterAll.value = false;
        // Toggle the current state
        filterTopRated.value = !filterTopRated.value;
        break;
      case 'BI Verified':
        filterAll.value = false;
        // Toggle the current state
        filterVerified.value = !filterVerified.value;
        break;
      case 'BI Assured':
        filterAll.value = false;
        // Toggle the current state
        filterAssured.value = !filterAssured.value;
        break;
    }

    // If all filters are off, set All to true
    if (!filterOpenNow.value &&
        !filterTopRated.value &&
        !filterVerified.value &&
        !filterAssured.value) {
      filterAll.value = true;
    }

    // Only fetch if something changed
    if (shouldRefetch) {
      page.value = 1; // Reset page for new filter
      
      // Clear sectioned data before new fetch
      exactMatches.clear();
      relatedMatches.clear();
      others.clear();
      
      fetchRestaurants();
    }
  }

  // Method to get section counts for UI
  Map<String, int> getSectionCounts() {
    return {
      'exactMatches': exactMatches.length,
      'relatedMatches': relatedMatches.length,
      'others': others.length,
    };
  }

  // Method to check if any section has data
  bool get hasSectionedData {
    return exactMatches.isNotEmpty || 
           relatedMatches.isNotEmpty || 
           others.isNotEmpty;
  }

  // Method to get all restaurants in a specific section
  List<RestaurantModel> getRestaurantsBySection(String section) {
    switch (section.toLowerCase()) {
      case 'exact':
      case 'exactmatches':
        return exactMatches.toList();
      case 'related':
      case 'relatedmatches':
        return relatedMatches.toList();
      case 'others':
        return others.toList();
      default:
        return restaurants.toList();
    }
  }

  // Method to check if a specific section is empty
  bool isSectionEmpty(String section) {
    switch (section.toLowerCase()) {
      case 'exact':
      case 'exactmatches':
        return exactMatches.isEmpty;
      case 'related':
      case 'relatedmatches':
        return relatedMatches.isEmpty;
      case 'others':
        return others.isEmpty;
      default:
        return restaurants.isEmpty;
    }
  }
}