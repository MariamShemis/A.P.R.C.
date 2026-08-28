import 'package:a_p_r_c/feature/main_layout/products/data/model/installation_model.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/maintance_model.dart';
import 'package:a_p_r_c/feature/product_material_list/data/model/product_material_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  static const String collectionName = "products";

  String id;
  String productNumber;
  String productName;
  String description;
  String category;
  String material;
  String color;
  String dimensions;
  DateTime? productDate;
  int quantity;
  String mainImage;
  List<String> images;
  String? materialTableName;
  List<String>? materialColumns;
  List<ProductMaterialModel> materialList;
  List<InstallationModel> installations;
  List<MaintenanceModel> maintenances;

  DateTime createdAt;
  DateTime? updatedAt;

  ProductModel({
    required this.id,
    required this.productNumber,
    required this.productName,
    required this.description,
    required this.category,
    required this.material,
    required this.color,
    required this.dimensions,
    this.productDate,
    required this.quantity,
    required this.mainImage,
    required this.images,
    required this.installations,
    required this.materialColumns,
    required this.materialTableName,
    required this.materialList,
    required this.maintenances,
    required this.createdAt,
    this.updatedAt,
  });

  int get installedQuantity =>
      installations.fold(0, (sum, item) => sum + item.quantity);

  int get maintenanceQuantity =>
      maintenances.fold(0, (sum, item) => sum + item.quantity);

  int get availableQuantity {
    final available = quantity - installedQuantity - maintenanceQuantity;
    return available < 0 ? 0 : available;
  }

  bool get isAvailable => availableQuantity > 0;

  bool get isInstalled => installedQuantity > 0;

  bool get hasMaintenance => maintenanceQuantity > 0;

  bool get isNew => !hasMaintenance;

  String get searchableText {
    final installationsText = installations
        .map((e) {
          return [
            e.id,
            e.supervisor,
            e.location,
            e.quantity.toString(),
            e.installationDate?.toString() ?? '',
          ].join(' ');
        })
        .join(' ');

    final maintenancesText = maintenances
        .map((e) {
          return [
            e.id,
            e.supervisor,
            e.location,
            e.quantity.toString(),
            e.notes,
            e.maintenanceDate?.toString() ?? '',
          ].join(' ');
        })
        .join(' ');

    final materialsText = materialList
        .map((e) {
          return e.toString();
        })
        .join(' ');

    return [
      productNumber,
      productName,
      description,
      category,
      material,
      color,
      dimensions,
      quantity.toString(),
      availableQuantity.toString(),
      installedQuantity.toString(),
      maintenanceQuantity.toString(),
      installationsText,
      maintenancesText,
      materialsText,
    ].join(' ');
  }

  bool matchesProductQuery(String query) {
    return _matchesQuery(searchableText, query);
  }

  bool matchesInstallationQuery(String query) {
    return _matchesQuery(installationSearchText, query);
  }

  bool matchesMaintenanceQuery(String query) {
    return _matchesQuery(maintenanceSearchText, query);
  }

  bool _matchesQuery(String text, String query) {
    if (query.trim().isEmpty) {
      return true;
    }

    final normalizedText = _normalizeText(text);
    final normalizedQuery = _normalizeText(query);

    final tokens = normalizedQuery
        .split(' ')
        .where((token) => token.isNotEmpty)
        .toList();

    return tokens.every((token) => normalizedText.contains(token));
  }

  static String _normalizeText(String input) {
    return input
        .toLowerCase()
        .replaceAll(RegExp(r'\s*([xX\*×\-\/])\s*'), r'$1')
        .replaceAll('"', 'inch')
        .replaceAll("''", 'inch')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  String get installationSearchText {
    final installationData = installations
        .map((e) {
          return [
            e.id,
            e.supervisor,
            e.location,
            e.quantity.toString(),
            e.installationDate?.toString() ?? '',
          ].join(' ');
        })
        .join(' ');

    return [
      productNumber,
      productName,
      description,
      category,
      material,
      color,
      dimensions,
      quantity.toString(),
      availableQuantity.toString(),
      installedQuantity.toString(),
      installationData,
    ].join(' ');
  }

  String get maintenanceSearchText {
    final maintenanceData = maintenances
        .map((e) {
          return [
            e.id,
            e.supervisor,
            e.location,
            e.quantity.toString(),
            e.notes,
            e.maintenanceDate?.toString() ?? '',
          ].join(' ');
        })
        .join(' ');

    return [
      productNumber,
      productName,
      description,
      category,
      material,
      color,
      dimensions,
      quantity.toString(),
      availableQuantity.toString(),
      maintenanceQuantity.toString(),
      maintenanceData,
    ].join(' ');
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"] ?? "",
      productNumber: json["productNumber"] ?? "",
      productName: json["productName"] ?? "",
      description: json["description"] ?? "",
      category: json["category"] ?? "",
      material: json["material"] ?? "",
      color: json["color"] ?? "",
      dimensions: json["dimensions"] ?? "",
      productDate: json["productDate"] != null
          ? (json["productDate"] as Timestamp).toDate()
          : null,
      quantity: json["quantity"] ?? 0,
      //isOld: json["isOld"] ?? false,
      mainImage: json["mainImage"] ?? "",
      materialTableName: json["materialTableName"],
      materialColumns: json["materialColumns"] != null
          ? List<String>.from(json["materialColumns"])
          : null,
      images: List<String>.from(json["images"] ?? []),
      installations: (json["installations"] as List? ?? [])
          .map((e) => InstallationModel.fromJson(e))
          .toList(),
      maintenances: (json["maintenances"] as List? ?? [])
          .map((e) => MaintenanceModel.fromJson(e))
          .toList(),
      createdAt: (json["createdAt"] as Timestamp).toDate(),
      updatedAt: json["updatedAt"] != null
          ? (json["updatedAt"] as Timestamp).toDate()
          : null,
      materialList: (json["materialList"] as List? ?? [])
          .map((e) => ProductMaterialModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "productNumber": productNumber,
      "productName": productName,
      "description": description,
      "category": category,
      "material": material,
      "color": color,
      "dimensions": dimensions,
      "productDate": productDate == null
          ? null
          : Timestamp.fromDate(productDate!),
      "quantity": quantity,
      "materialTableName": materialTableName,
      "materialColumns": materialColumns,
      "mainImage": mainImage,
      "images": images,
      "installations": installations.map((e) => e.toJson()).toList(),
      "maintenances": maintenances.map((e) => e.toJson()).toList(),
      "createdAt": Timestamp.fromDate(createdAt),
      "updatedAt": updatedAt == null ? null : Timestamp.fromDate(updatedAt!),
      "materialList": materialList.map((e) => e.toJson()).toList(),
    };
  }
}

enum ProductFilter { all, available, installed, maintenance, newProduct }
