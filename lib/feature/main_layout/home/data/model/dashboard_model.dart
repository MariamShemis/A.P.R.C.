class DashboardModel {
  final int totalProducts;
  final int totalItems;

  final int availableProducts;
  final int availableItems;

  final int installedProducts;
  final int installedItems;

  final int maintenanceProducts;
  final int maintenanceItems;

  final int newProducts;
  final int newItems;

  DashboardModel({
    required this.totalProducts,
    required this.totalItems,
    required this.availableProducts,
    required this.availableItems,
    required this.installedProducts,
    required this.installedItems,
    required this.maintenanceProducts,
    required this.maintenanceItems,
    required this.newProducts,
    required this.newItems,
  });
}