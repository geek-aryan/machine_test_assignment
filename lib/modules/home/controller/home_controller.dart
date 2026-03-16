import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/company_model.dart';
import '../../../data/repositories/company_repository.dart';

class HomeController extends GetxController {
  final CompanyRepository repository;

  HomeController(this.repository);

  var companies = <CompanyModel>[].obs;

  var isLoading = false.obs;
  var isMoreLoading = false.obs;

  int page = 1;
  bool hasMore = true;

  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();

    fetchCompanies();

    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        loadMore();
      }
    });
  }

  Future<void> fetchCompanies() async {
    try {
      isLoading.value = true;
      page = 1;

      final data = await repository.fetchCompanies(page: page);

      companies.value = data;

      if (data.isEmpty) {
        hasMore = false;
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMore() async {
    if (isMoreLoading.value || !hasMore) return;

    try {
      isMoreLoading.value = true;

      page++;

      final data = await repository.fetchCompanies(page: page);

      if (data.isEmpty) {
        hasMore = false;
      } else {
        companies.addAll(data);
      }
    } finally {
      isMoreLoading.value = false;
    }
  }

  Future<void> refreshCompanies() async {
    page = 1;
    hasMore = true;
    await fetchCompanies();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
