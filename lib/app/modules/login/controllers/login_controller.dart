import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/services/db_helper.dart';
import '../../../routes/app_routes.dart';

class LoginController extends GetxController {
  final emailC = TextEditingController();
  final passC = TextEditingController();

  var isLoading = false.obs;
  final box = GetStorage();
  final dbHelper = DbHelper();

  var isObscure = true.obs;
  var isRememberMe = false.obs;

  void login() async {
    String email = emailC.text;
    String pass = passC.text;

    if (email.isEmpty || pass.isEmpty) {
      Get.snackbar(
        "Error",
        "Isi semua field",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    // Cek ke SQLite
    var user = await dbHelper.login(email, pass);

    await Future.delayed(const Duration(seconds: 1)); // Efek loading sebentar
    isLoading.value = false;

    if (user != null) {
      // Simpan session (id user, nama, dan userId) ke GetStorage
      box.write('token', 'logged_in_${user.id}');
      box.write('userName', user.nama);
      box.write('userId', user.id); // 👈 TAMBAHAN INI UNTUK PROFILE

      Get.offAllNamed(Routes.MAIN);
      Get.snackbar(
        "Sukses",
        "Selamat Datang ${user.nama}",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } else {
      Get.snackbar(
        "Gagal",
        "Email atau Password salah",
        backgroundColor: Colors.orangeAccent,
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    emailC.dispose();
    passC.dispose();
    super.onClose();
  }
}
