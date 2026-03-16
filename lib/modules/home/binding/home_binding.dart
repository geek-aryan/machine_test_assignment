import 'package:get/get.dart';
import '../../../data/repositories/company_repository.dart';
import '../../../core/api/api_client.dart';
import '../controller/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ApiClient());

    Get.lazyPut(() => CompanyRepository(Get.find()));

    Get.lazyPut(() => HomeController(Get.find()));
  }
}
