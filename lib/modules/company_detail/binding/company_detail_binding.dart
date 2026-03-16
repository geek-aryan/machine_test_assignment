import 'package:get/get.dart';
import '../controller/company_detail_controller.dart';

class CompanyDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CompanyDetailController(Get.find(), Get.arguments['id']));
  }
}
