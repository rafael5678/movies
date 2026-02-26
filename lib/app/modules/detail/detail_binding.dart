import 'package:get/get.dart';
import 'package:global_status/app/modules/detail/detail_controller.dart';

/// Binding del módulo Detail. Inyecta el [DetailController].
class DetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetailController>(() => DetailController());
  }
}
