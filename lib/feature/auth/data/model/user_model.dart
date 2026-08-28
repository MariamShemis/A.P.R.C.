import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  static const String collectionName = "users";

  String id;
  String name;
  String email;
  String phone;
  bool biometricEnabled;
  String? image;
  String? birthday;
  String? gender;
  String? jobTitle;

  DateTime createdAt;
//   String role;
// String ownerId;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.image,
    this.biometricEnabled = false,
    this.jobTitle,
    this.birthday,
    this.gender,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      image: json["image"],
      birthday: json["birthday"],
      gender: json["gender"],
      createdAt: (json["createdAt"] as Timestamp).toDate(),
      jobTitle: json["jobTitle"],
      biometricEnabled: json["biometricEnabled"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "phone": phone,
      "image": image,
      "birthday": birthday,
      "gender": gender,
      "jobTitle": jobTitle,
      "biometricEnabled": biometricEnabled,
      "createdAt": Timestamp.fromDate(createdAt),
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? jobTitle,
    String? image,
    String? birthday,
    String? gender,
    DateTime? createdAt,
    bool? biometricEnabled,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      jobTitle: jobTitle ?? this.jobTitle,
      phone: phone ?? this.phone,
      image: image ?? this.image,
      birthday: birthday ?? this.birthday,
      gender: gender ?? this.gender,
      createdAt: createdAt ?? this.createdAt,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled
    );
  }
}
