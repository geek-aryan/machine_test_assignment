import 'package:get/get.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_constants.dart';
import '../models/company_model.dart';

class CompanyRepository {
  final ApiClient api;

  CompanyRepository(this.api);

  Future<List<CompanyModel>> fetchCompanies({required int page}) async {
    try {
      final response = await api.get("${ApiConstants.companies}?page=$page");

      return (response.data as List)
          .map((e) => CompanyModel.fromJson(e))
          .toList();
    } catch (error) {
      Get.snackbar("Error", error.toString());
      return [];
    }
  }

  Future<CompanyModel> fetchCompanyById(int id) async {
    try {
      final response = await api.get("${ApiConstants.companies}/$id");

      return CompanyModel.fromJson(response.data);
    } catch (error) {
      Get.snackbar("Error", error.toString());
      return CompanyModel();
    }
  }
}
