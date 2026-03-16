import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:machine_test_assignment/modules/auth/controller/auth_controller.dart';
import '../../../app/routes/app_routes.dart';
import '../controller/home_controller.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Companies")),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: () async {
            controller.page = 1;
            controller.hasMore = true;
            await controller.fetchCompanies();
          },
          child: controller.companies.isEmpty
              ? const Center(child: Text("No companies found"))
              : ListView.builder(
                  controller: controller.scrollController,
                  itemCount:
                      controller.companies.length +
                      (controller.isMoreLoading.value ? 1 : 0),
                  itemBuilder: (_, index) {
                    /// Bottom loader
                    if (index == controller.companies.length) {
                      return const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final company = controller.companies[index];

                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: InkWell(
                        onTap: () {
                          Get.toNamed(
                            AppRoutes.companyDetail,
                            arguments: {'id': company.id},
                          );
                        },
                        child: ListTile(
                          title: Text(company.name ?? ""),
                          subtitle: Text(company.address ?? ""),
                        ),
                      ),
                    );
                  },
                ),
        );
      }),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          AuthController authController = Get.find<AuthController>();
          authController.logout();
        },
        child: const Icon(Icons.logout),
      ),
    );
  }
}
