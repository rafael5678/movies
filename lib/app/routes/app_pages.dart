import 'package:get/get.dart';
import 'package:global_status/app/modules/home/home_binding.dart';
import 'package:global_status/app/modules/home/home_view.dart';
import 'package:global_status/app/modules/detail/detail_binding.dart';
import 'package:global_status/app/modules/detail/detail_view.dart';
import 'package:global_status/app/modules/favorites/favorites_view.dart';
import 'app_routes.dart';

/// Definición de todas las páginas y sus bindings.
class AppPages {
  static final List<GetPage<dynamic>> routes = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.detail,
      page: () => const DetailView(),
      binding: DetailBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.favorites,
      page: () => const FavoritesView(),
    ),
  ];
}
