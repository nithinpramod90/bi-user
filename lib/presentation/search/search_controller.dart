import 'dart:developer';

import 'package:brands_info/network/api_service.dart';
import 'package:brands_info/presentation/ps_list/ps_list_screen.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'dart:convert';

class SearchScreenController extends GetxController {
  final searchQuery = ''.obs;
  final recentSearches = <String>[].obs;
  final suggestions = <String>[].obs;
  final isLoading = false.obs;
  final showSuggestions = false.obs;
  final secureStorage = FlutterSecureStorage();

  final ignoreSuggestions = false.obs;
  Timer? _debounce;
  late final ApiService _apiService;

  SearchScreenController() {
    _apiService = ApiService();
  }

  @override
  void onInit() {
    super.onInit();
    isLoading.value = true;
    _loadRecentSearches();

    ever(searchQuery, (query) {
      if (ignoreSuggestions.value) {
        ignoreSuggestions.value = false;
        return;
      }
      if (query.isEmpty) {
        suggestions.clear();
        showSuggestions.value = false;
      } else {
        _debounceSearchQuery(query);
        showSuggestions.value = true;
      }
    });
  }

  @override
  void onClose() {
    _debounce?.cancel();
    super.onClose();
  }

  void _debounceSearchQuery(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 300), () {
      fetchSuggestions(query);
    });
  }

  Future<void> fetchSuggestions(String query) async {
    if (query.isEmpty) return;
    isLoading.value = true;

    try {
      String endpoint = '/users/suggestions/?q=$query/';
      if (!endpoint.endsWith('/')) endpoint += '/';

      final response = await _apiService.get_u(endpoint);
      print('API Response: $response');

      if (response != null && response['suggestions'] != null) {
        final List<dynamic> suggestionsData = response['suggestions'];
        print('Extracted suggestions: $suggestionsData');

        suggestions
            .assignAll(suggestionsData.map((e) => e.toString()).toList());
        print('Final suggestions list: ${suggestions.toList()}');
      } else {
        print('No suggestions found in response');
        suggestions.clear();
      }
    } on RefreshTokenExpiredException {
      // This is the exact case we wanted to detect:
      log('🔒 Refresh session has expired—user must log in again.');
      // Optionally show a dialog or snackbar before redirect
    } catch (e) {
      print('Error fetching suggestions: $e');
      suggestions.clear();
    } finally {
      isLoading.value = false;
    }
  }

  void updateSearchQuery(String query) {
    ignoreSuggestions.value = true;
    searchQuery.value = query;
  }

  // ignore: non_constant_identifier_names
  void updateSearchQuery_controller(String query) {
    searchQuery.value = query;
  }

  void addSearch(String query) {
    recentSearches.remove(query);
    recentSearches.insert(0, query);

    if (recentSearches.length > 10) {
      recentSearches.removeLast();
    }

    _saveRecentSearches();
  }

  void selectRecentSearch(String query) {
    if (recentSearches.contains(query)) {
      recentSearches.remove(query);
      recentSearches.insert(0, query);
      _saveRecentSearches();
    }
  }

  void selectSuggestion(String suggestion) {
    addSearch(suggestion);
  }

  void clearSearch() {
    searchQuery.value = '';
    showSuggestions.value = false;
    suggestions.clear();
  }

  void resetState() {
    clearSearch();
    suggestions.clear();
    showSuggestions.value = false;
  }

  // When navigating to a new screen
  void navigateToSearchResult(String query) {
    // Navigate first
    Get.off(() => PSListScreen(searchquery: query));

    // Then do the rest with a slight delay
    Future.delayed(Duration(milliseconds: 100), () {
      addSearch(query);
      resetState();
    });
  }

  /// 🔐 Save recent searches using flutter_secure_storage
  void _saveRecentSearches() async {
    try {
      final jsonString = jsonEncode(recentSearches);
      await secureStorage.write(key: 'recent_searches', value: jsonString);
    } catch (e) {
      log('Error saving recent searches: $e');
    }
  }

  /// 🔐 Load recent searches from flutter_secure_storage
  void _loadRecentSearches() async {
    await Future.delayed(Duration(seconds: 2));
    try {
      final jsonString = await secureStorage.read(key: 'recent_searches');
      if (jsonString != null) {
        final List<dynamic> decoded = jsonDecode(jsonString);
        recentSearches.assignAll(decoded.cast<String>());
      }
    } catch (e) {
      log('Error loading recent searches: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
