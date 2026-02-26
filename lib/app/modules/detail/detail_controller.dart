import 'package:get/get.dart';
import 'package:global_status/app/data/models/movie_model.dart';

/// Controlador del módulo Detail. Obtiene la película pasada por argumentos.
class DetailController extends GetxController {
  /// Película actual recibida por navegación.
  late final Movie movie;

  @override
  void onInit() {
    super.onInit();
    movie = Get.arguments as Movie;
  }
}
