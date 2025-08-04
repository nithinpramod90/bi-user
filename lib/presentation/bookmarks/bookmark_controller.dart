import 'package:brands_info/bindings/api_binding.dart';
import 'package:brands_info/network/api_service.dart';
import 'package:brands_info/presentation/bookmarks/model/bookmark_model.dart';
import 'package:get/get.dart';
import 'dart:developer';

class UserGroupController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final appCtrl = Get.find<AppController>();

  // Observable variables
  final RxBool isLoading = false.obs;
  final RxList<UserGroup> userGroups = <UserGroup>[].obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();

    ever(appCtrl.isLoggedIn, (bool isLoggedIn) {
      if (isLoggedIn) {
        fetchUserGroups();
      } else {
        userGroups.clear();
      }
    });
  }

  void initializer() {
    if (appCtrl.isLoggedIn.value) {
      fetchUserGroups();
    }
  }

  // Fetch user groups from API
  Future<void> fetchUserGroups() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      error.value = '';

      final response = await _apiService.get('/users/groups/user/');

      if (response != null) {
        final List<dynamic> groupsJson = response;
        final List<UserGroup> groups = groupsJson
            .map((groupJson) => UserGroup.fromJson(groupJson))
            .toList();

        userGroups.value = groups;
        log('Fetched ${groups.length} user groups');
      }
    } catch (e) {
      error.value = 'Failed to load user groups: $e';
      log('Error fetching user groups: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Get a specific user group by ID
  UserGroup? getUserGroupById(int id) {
    try {
      return userGroups.firstWhere((group) => group.id == id);
    } catch (e) {
      log('User group with ID $id not found');
      return null;
    }
  }

  // Get all liked businesses from all groups
  List<Business> getAllLikedBusinesses() {
    final List<Business> allBusinesses = [];
    for (var group in userGroups) {
      allBusinesses.addAll(group.likedBusinesses);
    }
    return allBusinesses;
  }

  // Get liked businesses by city
  List<Business> getLikedBusinessesByCity(String city) {
    final List<Business> filteredBusinesses = [];
    for (var group in userGroups) {
      filteredBusinesses.addAll(group.likedBusinesses.where(
          (business) => business.city.toLowerCase() == city.toLowerCase()));
    }
    return filteredBusinesses;
  }
}
