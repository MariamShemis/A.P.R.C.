import 'package:cloud_firestore/cloud_firestore.dart';

class InstallationModel {
  String id;

  String supervisor;

  String location;

  int quantity;

  DateTime? installationDate;

  InstallationModel({
    required this.id,
    required this.supervisor,
    required this.location,
    required this.quantity,
    this.installationDate,
  });

  factory InstallationModel.fromJson(Map<String,dynamic> json){
    return InstallationModel(
      id: json["id"],
      supervisor: json["supervisor"],
      location: json["location"],
      quantity: json["quantity"],
      installationDate: json["installationDate"] != null
          ? (json["installationDate"] as Timestamp).toDate()
          : null,
    );
  }

  Map<String,dynamic> toJson(){
    return{
      "id":id,
      "supervisor":supervisor,
      "location":location,
      "quantity":quantity,
      "installationDate": installationDate == null
          ? null
          : Timestamp.fromDate(installationDate!),
    };
  }
}