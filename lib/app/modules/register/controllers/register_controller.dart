import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/db_helper.dart';
import '../../../routes/app_routes.dart';

class RegisterController extends GetxController {
  final namaC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  
  var isLoading = false.obs;
  var isObscure = true.obs;
  
  final dbHelper = DbHelper();

  void register() async {
    String nama = namaC.text;
    String email = emailC.text;
    String pass = passC.text;

    if (nama.isEmpty || email.isEmpty || pass.isEmpty) {
      Get.snackbar(
        "Error",
        "Semua kolom harus diisi",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }
    
    // Validasi email sederhana
    if (!GetUtils.isEmail(email)) {
      Get.snackbar(
        "Error",
        "Email tidak valid",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    
    try {
      // Simpan ke SQLite
      await dbHelper.insertUser({
        'nama': nama,
        'email': email,
        'password': pass,
      });

      await Future.delayed(const Duration(seconds: 1)); // Efek loading
      isLoading.value = false;
      
      Get.snackbar(
        "Sukses", 
        "Registrasi berhasil, silakan login",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      
      // Kembali ke halaman Login
      Get.offAllNamed(Routes.LOGIN);
      
    } catch (e) {
      isLoading.value = false;
      print("Error register: $e");
      Get.snackbar(
        "Error",
        "Gagal mendaftar, coba lagi nanti",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }
}
