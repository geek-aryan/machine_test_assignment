import 'package:get/get.dart';
import '../../../data/models/company_model.dart';
import '../../../data/repositories/company_repository.dart';

class CompanyDetailController extends GetxController {
  final CompanyRepository repository;

  CompanyDetailController(this.repository, this.id);

  final int id;

  var company = CompanyModel().obs;

  var isLoading = false.obs;

  @override
  void onInit() {
    fetchCompany();
    super.onInit();
  }

  Future fetchCompany() async {
    isLoading.value = true;

    company.value = await repository.fetchCompanyById(id);

    isLoading.value = false;
  }
}
