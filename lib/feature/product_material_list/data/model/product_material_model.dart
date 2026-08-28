// class ProductMaterialModel {
//   int no;
//   String tagName;
//   int abb;
//   int spriano;
//   int rose;
//   int yokogawa;
//   String notes;
//
//   ProductMaterialModel({
//     required this.no,
//     required this.tagName,
//     required this.abb,
//     required this.spriano,
//     required this.rose,
//     required this.yokogawa,
//     required this.notes,
//   });
//
//   int get count => abb + spriano + rose + yokogawa;
//
//   factory ProductMaterialModel.fromJson(Map<String, dynamic> json) {
//     return ProductMaterialModel(
//       no: json["no"] ?? 0,
//       tagName: json["tagName"] ?? "",
//       abb: json["abb"] ?? 0,
//       spriano: json["spriano"] ?? 0,
//       rose: json["rose"] ?? 0,
//       yokogawa: json["yokogawa"] ?? 0,
//       notes: json["notes"] ?? "",
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       "no": no,
//       "tagName": tagName,
//       "abb": abb,
//       "spriano": spriano,
//       "rose": rose,
//       "yokogawa": yokogawa,
//       "count": count,
//       "notes": notes,
//     };
//   }
// }

class ProductMaterialModel {
  int no;
  String tagName;
  Map<String, int> brands;
  String notes;

  ProductMaterialModel({
    required this.no,
    required this.tagName,
    required this.brands,
    required this.notes,
  });

  int get count => brands.values.fold(0, (sum, val) => sum + val);

  factory ProductMaterialModel.fromJson(Map<String, dynamic> json) {
    return ProductMaterialModel(
      no: json["no"] ?? 0,
      tagName: json["tagName"] ?? "",
      brands: Map<String, int>.from(json["brands"] ?? {}),
      notes: json["notes"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "no": no,
      "tagName": tagName,
      "brands": brands,
      "count": count,
      "notes": notes,
    };
  }
}