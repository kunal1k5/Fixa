class DeviceInfo {
  final String brand;
  final String model;

  DeviceInfo({required this.brand, required this.model});
}

class RepairRequestEntity {
  final String? id;
  final String customerId;
  final String shopId;
  final DeviceInfo device;
  final List<String> issuesSelected;
  final String issueDescription;
  final List<String> imagePaths;

  RepairRequestEntity({
    this.id,
    required this.customerId,
    required this.shopId,
    required this.device,
    required this.issuesSelected,
    required this.issueDescription,
    required this.imagePaths,
  });
}
