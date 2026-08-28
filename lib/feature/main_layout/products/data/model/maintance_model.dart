import 'package:cloud_firestore/cloud_firestore.dart';

class MaintenanceModel {
  String id;
  String supervisor;
  String location;
  int quantity;
  String notes;
  DateTime? maintenanceDate;

  MaintenanceModel({
    required this.id,
    required this.supervisor,
    required this.location,
    required this.quantity,
    required this.notes,
    this.maintenanceDate,
  });

  factory MaintenanceModel.fromJson(Map<String, dynamic> json) {
    return MaintenanceModel(
      id: json["id"] ?? "",
      supervisor: json["supervisor"] ?? "",
      location: json["location"] ?? "",
      quantity: json["quantity"] ?? 0,
      notes: json["notes"] ?? "",
      maintenanceDate: json["maintenanceDate"] != null
          ? (json["maintenanceDate"] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "supervisor": supervisor,
      "location": location,
      "quantity": quantity,
      "notes": notes,
      "maintenanceDate": maintenanceDate == null
          ? null
          : Timestamp.fromDate(maintenanceDate!),
    };
  }
}
