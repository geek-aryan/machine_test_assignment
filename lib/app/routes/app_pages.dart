import 'package:get/get.dart';
import '../../modules/auth/view/login_page.dart';
import '../../modules/auth/view/register_page.dart';
import '../../modules/company_detail/binding/company_detail_binding.dart';
import '../../modules/company_detail/view/company_detail_page.dart';
import '../../modules/home/view/home_page.dart';
import '../../modules/home/binding/home_binding.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(name: AppRoutes.login, page: () => LoginPage()),
    GetPage(name: AppRoutes.register, page: () => RegisterPage()),
    GetPage(
      name: AppRoutes.home,
      page: () => HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.companyDetail,
      page: () => CompanyDetailPage(),
      binding: CompanyDetailBinding(),
    ),
  ];
}
