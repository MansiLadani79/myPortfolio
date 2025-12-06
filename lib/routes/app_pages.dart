import 'package:get/get.dart';
import '../bindings/portfolio_binding.dart';
import '../views/home_view.dart';

class AppPages {
  static const String initial = Routes.home;

  static final routes = [
    GetPage(
      name: Routes.home,
      page: () => const HomeView(),
      binding: PortfolioBinding(),
    ),
  ];
}

class Routes {
  static const String home = '/home';
}

