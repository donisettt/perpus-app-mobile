import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    // Simulasi loading 2 detik lalu cek sesi
    Future.delayed(const Duration(seconds: 2), () {
      checkSession();
    });
  }

  void checkSession() {
    // Cek apakah ada token tersimpan
    if (box.hasData('token')) {
      // Jika ada, langsung ke Home (TODO: Buat Home nanti)
      // Untuk sementara kita arahkan ke Login dulu atau print info
      Get.offAllNamed(Routes.LOGIN);
      print("User sudah login sebelumnya");
    } else {
      // Jika tidak ada, ke Login
      Get.offAllNamed(Routes.LOGIN);
    }
  }
}
