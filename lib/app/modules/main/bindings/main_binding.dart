import 'package:get/get.dart';
import '../../home/controllers/home_controller.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../library/controllers/library_controller.dart';
import '../controllers/main_controller.dart';
import '../../statistics/controllers/statistics_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<LibraryController>(() => LibraryController());
    Get.lazyPut<ProfileController>(() => ProfileController());
    Get.lazyPut<StatisticsController>(() => StatisticsController());
  }
}
