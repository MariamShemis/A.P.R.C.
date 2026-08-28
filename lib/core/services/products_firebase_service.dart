import 'package:a_p_r_c/feature/main_layout/home/data/model/category_statistics_model.dart';
import 'package:a_p_r_c/feature/main_layout/home/data/model/dashboard_model.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:a_p_r_c/feature/product_material_list/data/model/product_material_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductsFirebaseServices {
  ProductsFirebaseServices._();

  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  ///==========================
  /// User Document
  ///==========================

  static DocumentReference<Map<String, dynamic>> _userDoc(String uid) {
    return _firestore.collection("users").doc(uid);
  }

  ///==========================
  /// Products Collection
  ///==========================

  static CollectionReference<ProductModel> getProductsCollection(String uid) {
    return _userDoc(uid)
        .collection(ProductModel.collectionName)
        .withConverter<ProductModel>(
          fromFirestore: (snapshot, _) =>
              ProductModel.fromJson(snapshot.data()!),
          toFirestore: (product, _) => product.toJson(),
        );
  }

  ///==========================
  /// Add Product
  ///==========================

  static Future<void> addProduct({
    required String uid,
    required ProductModel product,
  }) async {
    final doc = getProductsCollection(uid).doc();

    product.id = doc.id;

    await doc.set(product);
  }

  ///==========================
  /// Update Product
  ///==========================

  static Future<void> updateProduct({
    required String uid,
    required ProductModel product,
  }) async {
    await getProductsCollection(uid).doc(product.id).update(product.toJson());
  }

  ///==========================
  /// Delete Product
  ///==========================

  static Future<void> deleteProduct({
    required String uid,
    required String productId,
  }) async {
    await getProductsCollection(uid).doc(productId).delete();
  }

  ///==========================
  /// Get Product
  ///==========================

  static Future<ProductModel?> getProduct({
    required String uid,
    required String productId,
  }) async {
    final doc = await getProductsCollection(uid).doc(productId).get();

    return doc.data();
  }

  ///==========================
  /// Products Stream
  ///==========================

  static Stream<QuerySnapshot<ProductModel>> productsStream(String uid) {
    return getProductsCollection(
      uid,
    ).orderBy("createdAt", descending: true).snapshots();
  }

  ///==========================
  /// Get Products Once
  ///==========================

  static Future<List<ProductModel>> getProducts(String uid) async {
    final snapshot = await getProductsCollection(uid).get();

    return snapshot.docs.map((e) => e.data()).toList();
  }

  ///==========================
  /// Update Images
  ///==========================

  static Future<void> updateImages({
    required String uid,
    required String productId,
    required List<String> images,
  }) async {
    await getProductsCollection(uid).doc(productId).update({"images": images});
  }

  ///==========================
  /// Update Quantity
  ///==========================

  static Future<void> updateQuantity({
    required String uid,
    required String productId,
    required int quantity,
  }) async {
    await getProductsCollection(uid).doc(productId).update({
      "quantity": quantity,
      "availableQuantity": quantity,
    });
  }

  // ///==========================
  // /// Increase Quantity
  // ///==========================
  //
  // static Future<void> increaseQuantity({
  //   required String uid,
  //   required String productId,
  //   required int amount,
  // }) async {
  //   final product = await getProduct(uid: uid, productId: productId);
  //
  //   if (product == null) return;
  //
  //   await getProductsCollection(uid).doc(productId).update({
  //     "quantity": product.quantity + amount,
  //     "availableQuantity": product.availableQuantity + amount,
  //   });
  // }
  //
  // ///==========================
  // /// Decrease Quantity
  // ///==========================
  //
  // static Future<void> decreaseQuantity({
  //   required String uid,
  //   required String productId,
  //   required int amount,
  // }) async {
  //   final product = await getProduct(uid: uid, productId: productId);
  //
  //   if (product == null) return;
  //
  //   await getProductsCollection(uid).doc(productId).update({
  //     "quantity": product.quantity - amount,
  //     "availableQuantity": product.availableQuantity - amount,
  //   });
  // }

  // static Stream<List<ProductModel>> soldProductsStream(String uid) {
  //   return getProductsCollection(uid)
  //       .orderBy("createdAt", descending: true)
  //       .snapshots()
  //       .map(
  //         (snapshot) => snapshot.docs
  //             .map((e) => e.data())
  //             .where((product) => product.buyers.isNotEmpty)
  //             .toList(),
  //       );
  // }

  ///==========================
  /// Search By Product Number
  ///==========================

  static Future<List<ProductModel>> searchByProductNumber({
    required String uid,
    required String productNumber,
  }) async {
    final snapshot = await getProductsCollection(
      uid,
    ).where("productNumber", isEqualTo: productNumber).get();

    return snapshot.docs.map((e) => e.data()).toList();
  }

  ///==========================
  /// Search By Category
  ///==========================

  static Future<List<ProductModel>> searchByCategory({
    required String uid,
    required String category,
  }) async {
    final snapshot = await getProductsCollection(
      uid,
    ).where("category", isEqualTo: category).get();

    return snapshot.docs.map((e) => e.data()).toList();
  }

  ///==========================
  /// Search By Material
  ///==========================

  static Future<List<ProductModel>> searchByMaterial({
    required String uid,
    required String material,
  }) async {
    final snapshot = await getProductsCollection(
      uid,
    ).where("material", isEqualTo: material).get();

    return snapshot.docs.map((e) => e.data()).toList();
  }

  ///==========================
  /// Search By Color
  ///==========================

  static Future<List<ProductModel>> searchByColor({
    required String uid,
    required String color,
  }) async {
    final snapshot = await getProductsCollection(
      uid,
    ).where("color", isEqualTo: color).get();

    return snapshot.docs.map((e) => e.data()).toList();
  }

  ///==========================
  /// Search By Name
  ///==========================

  static Future<List<ProductModel>> searchByName({
    required String uid,
    required String name,
  }) async {
    final snapshot = await getProductsCollection(uid).get();

    return snapshot.docs
        .map((e) => e.data())
        .where(
          (product) =>
              product.productName.toLowerCase().contains(name.toLowerCase()),
        )
        .toList();
  }

  ///==========================
  /// Dashboard
  ///==========================

  static DashboardModel buildDashboard(List<ProductModel> products) {
    int totalProducts = products.length;
    int totalItems = 0;

    int availableProducts = 0;
    int availableItems = 0;

    int installedProducts = 0;
    int installedItems = 0;

    int maintenanceProducts = 0;
    int maintenanceItems = 0;

    int newProducts = 0;
    int newItems = 0;

    for (final product in products) {
      totalItems += product.quantity;

      final isInstalled = product.installations.isNotEmpty;
      final hasMaintenance = product.maintenances.isNotEmpty;

      if (!isInstalled) {
        availableProducts++;
        availableItems += product.availableQuantity;
      }

      if (isInstalled) {
        installedProducts++;
        installedItems += product.installedQuantity;
      }

      if (hasMaintenance) {
        maintenanceProducts++;
        maintenanceItems += product.maintenanceQuantity;
      }

      if (!hasMaintenance) {
        newProducts++;
        newItems += product.availableQuantity;
      }
    }

    return DashboardModel(
      totalProducts: totalProducts,
      totalItems: totalItems,
      availableProducts: availableProducts,
      availableItems: availableItems,
      installedProducts: installedProducts,
      installedItems: installedItems,
      maintenanceProducts: maintenanceProducts,
      maintenanceItems: maintenanceItems,
      newProducts: newProducts,
      newItems: newItems,
    );
  }

  static List<CategoryStatisticsModel> buildCategoryStatistics(
    List<ProductModel> products,
  ) {
    final Map<String, int> categories = {};

    for (final product in products) {
      categories[product.category] = (categories[product.category] ?? 0) + 1;
    }

    final list = categories.entries
        .map(
          (e) => CategoryStatisticsModel(
            category: e.key,
            productsCount: e.value,
            percentage: products.isEmpty ? 0 : e.value / products.length,
          ),
        )
        .toList();

    list.sort((a, b) => b.productsCount.compareTo(a.productsCount));

    return list;
  }

  static Stream<ProductModel> productStream(String uid, String productId) {
    return FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .collection("products")
        .doc(productId)
        .snapshots()
        .map((doc) => ProductModel.fromJson(doc.data()!));
  }

  static Stream<List<ProductModel>> installedProductsStream(String uid) {
    return getProductsCollection(uid)
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((e) => e.data())
              .where((product) => product.installations.isNotEmpty)
              .toList(),
        );
  }

  static Stream<List<ProductModel>> maintenanceProductsStream(String uid) {
    return getProductsCollection(uid)
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((e) => e.data())
              .where((product) => product.maintenances.isNotEmpty)
              .toList(),
        );
  }

  static Future<Map<String, dynamic>> getBackupData({
    required String uid,
  }) async {
    final user = await _userDoc(uid).get();

    final products = await _userDoc(
      uid,
    ).collection(ProductModel.collectionName).get();

    return {
      "user": user.data(),
      "products": products.docs.map((e) => {"id": e.id, ...e.data()}).toList(),
      "createdAt": DateTime.now().toIso8601String(),
    };
  }

  static Future<void> restoreBackupData({
    required String uid,
    required Map<String, dynamic> backupData,
  }) async {
    final batch = _firestore.batch();

    if (backupData["products"] != null) {
      for (final item in backupData["products"]) {
        final id = item["id"];

        final map = Map<String, dynamic>.from(item)..remove("id");

        if (map["createdAt"] != null) {
          map["createdAt"] = Timestamp.fromDate(
            DateTime.parse(map["createdAt"]),
          );
        }

        if (map["updatedAt"] != null) {
          map["updatedAt"] = Timestamp.fromDate(
            DateTime.parse(map["updatedAt"]),
          );
        }

        if (map["productDate"] != null) {
          map["productDate"] = Timestamp.fromDate(
            DateTime.parse(map["productDate"]),
          );
        }

        if (map["installations"] != null) {
          map["installations"] = (map["installations"] as List).map((e) {
            final installation = Map<String, dynamic>.from(e);

            if (installation["installationDate"] != null) {
              installation["installationDate"] = Timestamp.fromDate(
                DateTime.parse(installation["installationDate"]),
              );
            }

            return installation;
          }).toList();
        }

        if (map["maintenances"] != null) {
          map["maintenances"] = (map["maintenances"] as List).map((e) {
            final maintenance = Map<String, dynamic>.from(e);

            if (maintenance["maintenanceDate"] != null) {
              maintenance["maintenanceDate"] = Timestamp.fromDate(
                DateTime.parse(maintenance["maintenanceDate"]),
              );
            }

            return maintenance;
          }).toList();
        }

        final doc = _userDoc(
          uid,
        ).collection(ProductModel.collectionName).doc(id);

        batch.set(doc, map, SetOptions(merge: true));
      }
    }
    await batch.commit();
  }

  static Future<void> saveBackupInfo({
    required String uid,
    required String type,
  }) async {
    await _userDoc(
      uid,
    ).collection("backup").doc(type).set({"createdAt": Timestamp.now()});
  }

  static Stream<DocumentSnapshot<Map<String, dynamic>>> backupStream({
    required String uid,
    required String type,
  }) {
    return _userDoc(uid).collection("backup").doc(type).snapshots();
  }

  static Future<void> updateMaterialList({
    required String uid,
    required String productId,
    required String tableName,
    required List<String> columns,
    required List<ProductMaterialModel> list,
  }) async {
    await getProductsCollection(uid).doc(productId).update({
      "materialTableName": tableName,
      "materialColumns": columns,
      "materialList": list.map((e) => e.toJson()).toList(),
    });
  }
}
