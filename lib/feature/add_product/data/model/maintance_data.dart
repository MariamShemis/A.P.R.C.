import 'package:flutter/material.dart';

class MaintenanceData {
  String? id;

  DateTime? maintenanceDate;

  final TextEditingController supervisorController;
  final TextEditingController locationController;
  final TextEditingController quantityController;
  final TextEditingController dateController;
  final TextEditingController notesController;

  MaintenanceData({
    this.id,
    this.maintenanceDate,
    TextEditingController? supervisorController,
    TextEditingController? locationController,
    TextEditingController? quantityController,
    TextEditingController? dateController,
    TextEditingController? notesController,
  })  : supervisorController =
      supervisorController ?? TextEditingController(),
        locationController =
            locationController ?? TextEditingController(),
        quantityController =
            quantityController ?? TextEditingController(text: "1"),
        dateController =
            dateController ?? TextEditingController(),
        notesController =
            notesController ?? TextEditingController();

  void dispose() {
    supervisorController.dispose();
    locationController.dispose();
    quantityController.dispose();
    dateController.dispose();
    notesController.dispose();
  }
}