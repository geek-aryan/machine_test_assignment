import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/company_detail_controller.dart';

class CompanyDetailPage extends GetView<CompanyDetailController> {
  const CompanyDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(controller.company.value.name ?? "Company Details"),
        ),
      ),

      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Logo
                    Center(
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.grey[200],
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: controller.company.value.logo ?? "",
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,

                            placeholder: (context, url) =>
                                CircularProgressIndicator(),
                            errorWidget: (context, url, error) =>
                                Icon(Icons.error, size: 40),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    _infoTile("Company Name", controller.company.value.name),
                    _infoTile("CEO", controller.company.value.ceoName),
                    _infoTile("Address", controller.company.value.address),
                    _infoTile("Country", controller.company.value.country),
                    _infoTile("Zip Code", controller.company.value.zip),
                    _infoTile("Industry", controller.company.value.industry),
                    _infoTile(
                      "Employees",
                      controller.company.value.employeeCount?.toString(),
                    ),
                    _infoTile(
                      "Market Cap",
                      controller.company.value.marketCap?.toString(),
                    ),
                    _infoTile("Domain", controller.company.value.domain),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _infoTile(String title, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Card(
        child: ListTile(title: Text(title), subtitle: Text(value ?? "N/A")),
      ),
    );
  }
}
