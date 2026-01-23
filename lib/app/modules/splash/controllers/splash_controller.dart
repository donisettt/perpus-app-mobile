import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(seconds: 2), () {
      checkSession();
    });
  }

  void checkSession() {
    // Cek apakah ada token dan userId tersimpan
    final token = box.read('token');
    final userId = box.read('userId');

    if (token != null && userId != null) {
      // Jika ada session, langsung ke Main (Home)
      print("User sudah login sebelumnya - ID: $userId");
      Get.offAllNamed(Routes.MAIN);
    } else {
      // Jika tidak ada session, ke Login
      print("User belum login, arahkan ke Login");
      Get.offAllNamed(Routes.LOGIN);
    }
  }
}
