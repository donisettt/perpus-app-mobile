import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_colors.dart';

void main() async {
  await GetStorage.init();

  runApp(
    GetMaterialApp(
      title: "Aplikasi Perpustakaan",
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        // Font default bisa diset disini jika perlu
      ),
    ),
  );
}
