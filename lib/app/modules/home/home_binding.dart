import 'package:get/get.dart';
import 'package:global_status/app/modules/home/home_controller.dart';

/// Binding del módulo Home. Inyecta el [HomeController].
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
