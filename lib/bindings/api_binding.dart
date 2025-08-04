import 'package:brands_info/utils/secure_storage.dart';
import 'package:get/get.dart';
import 'package:brands_info/network/api_service.dart';

class ApiBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiService>(() => ApiService());
    Get.put(AppController());
  }
}

class AppController extends GetxController {
  var isLoggedIn = false.obs;
  var location = "".obs;
  var name = "".obs;
  var phone = "".obs;

  @override
  void onInit() {
    super.onInit();
    initialize();
  }

  Future<void> initialize() async {
    final status = await SecureStorage.isLogin();
    isLoggedIn.value = status == "yes";
    name.value = await SecureStorage.getName() ?? "";
    phone.value = await SecureStorage.getNumber() ?? "";
  }

  Future<void> setLogin(String? val, String? nam, String? phon) async {
    await SecureStorage.setIsLogin(val);
    await SecureStorage.setProfile(nam, phon);
    isLoggedIn.value = val == "yes";
    name.value = nam ?? "";
    phone.value = phon ?? "";
  }

  Future<void> logout() async {
    await SecureStorage.clearAuthData();
    isLoggedIn.value = false;
  }

  void setLocation(String val) async {
    await SecureStorage.setLocation(val);
    location.value = val;
  }
}
//dependency injection of apiservice
