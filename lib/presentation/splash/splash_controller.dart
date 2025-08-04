import 'package:brands_info/network/api_service.dart';
import 'package:brands_info/presentation/main/main_screen_v1.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  final ApiService apiService = Get.find<ApiService>();

  @override
  void onInit() {
    super.onInit();
    _startSplashSequence();
  }

  void _startSplashSequence() async {
    await Future.delayed(const Duration(seconds: 2));
    _navigateToHome();
  }

  void _navigateToHome() {
    Get.off(() => MainV1());
  }
}
