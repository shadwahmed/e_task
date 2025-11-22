import 'package:easacc_task/feauters/home/home_view.dart';
import 'package:easacc_task/feauters/setting/manager/setting_binding.dart';
import 'package:easacc_task/feauters/web/web_view.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import '../../feauters/login/login_view.dart' show LoginView;
import '../../feauters/setting/manager/setting_view.dart';
import '../../feauters/web/web_view_binding.dart';

class AppRoutes {
  static const settings = '/settings';
  static const webview = '/Webview';
  static const homeView = '/homeView';
  static const loginView = '/loginView';
}

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.settings,
      page: () => SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.webview,
      page: () => const WebViewScreen(),
      binding: WebViewBinding(),
    ),
    GetPage(
      name: AppRoutes.homeView,
      page: () => HomeView(),
      // binding: WebViewBinding(),
    ),
    GetPage(
      name: AppRoutes.loginView,
      page: () => LoginView(),
    ),
  ];
}
