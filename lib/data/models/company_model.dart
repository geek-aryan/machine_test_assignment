class CompanyModel {
  int? id;
  String? name;
  String? address;
  String? zip;
  String? country;
  int? employeeCount;
  String? industry;
  int? marketCap;
  String? domain;
  String? logo;
  String? ceoName;

  CompanyModel({
    this.id,
    this.name,
    this.address,
    this.zip,
    this.country,
    this.employeeCount,
    this.industry,
    this.marketCap,
    this.domain,
    this.logo,
    this.ceoName,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      id: json["id"],
      name: json["name"],
      address: json["address"],
      zip: json["zip"],
      country: json["country"],
      employeeCount: json["employeeCount"],
      industry: json["industry"],
      marketCap: json["marketCap"],
      domain: json["domain"],
      logo: json["logo"],
      ceoName: json["ceoName"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "address": address,
      "zip": zip,
      "country": country,
      "employeeCount": employeeCount,
      "industry": industry,
      "marketCap": marketCap,
      "domain": domain,
      "logo": logo,
      "ceoName": ceoName,
    };
  }
}
