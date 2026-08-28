import 'package:flutter/material.dart';

class InstallationData {
  String? id;

  DateTime? installationDate;

  final TextEditingController supervisorController;
  final TextEditingController locationController;
  final TextEditingController quantityController;
  final TextEditingController dateController;

  InstallationData({
    this.id,
    this.installationDate,
    TextEditingController? supervisorController,
    TextEditingController? locationController,
    TextEditingController? quantityController,
    TextEditingController? dateController,
  })  : supervisorController =
      supervisorController ?? TextEditingController(),
        locationController =
            locationController ?? TextEditingController(),
        quantityController =
            quantityController ?? TextEditingController(text: "1"),
        dateController =
            dateController ?? TextEditingController();

  void dispose() {
    supervisorController.dispose();
    locationController.dispose();
    quantityController.dispose();
    dateController.dispose();
  }
}