import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../routes/app_routes.dart';

class HomeController extends GetxController {
  final box = GetStorage();
  var userName = "".obs;

  @override
  void onInit() {
    super.onInit();
    // Ambil nama yang disimpan di LoginController
    userName.value = box.read('userName') ?? "User";
  }

  void logout() {
    box.remove('token'); // Hapus session
    box.remove('userName');
    Get.offAllNamed(Routes.LOGIN); // Kembali ke login
  }
}
