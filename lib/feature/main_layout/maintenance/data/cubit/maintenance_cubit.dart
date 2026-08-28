import 'dart:async';

import 'package:a_p_r_c/core/services/firebase_auth_services.dart';
import 'package:a_p_r_c/core/services/products_firebase_service.dart';
import 'package:a_p_r_c/feature/main_layout/maintenance/data/cubit/maintenance_state.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MaintenanceCubit extends Cubit<MaintenanceState> {
  MaintenanceCubit() : super(MaintenanceInitial());

  static MaintenanceCubit get(context) => BlocProvider.of(context);

  List<ProductModel> allProducts = [];
  List<ProductModel> filteredProducts = [];

  String searchText = "";

  StreamSubscription<List<ProductModel>>? _subscription;

  Future<void> loadMaintenance() async {
    emit(MaintenanceLoading());

    try {
      final uid = FirebaseAuthServices.currentUserId()!;

      await _subscription?.cancel();

      _subscription = ProductsFirebaseServices.maintenanceProductsStream(uid)
          .listen(
            (products) {
              allProducts = products;
              applyFilter();
              emit(MaintenanceSuccess());
            },
            onError: (error) {
              emit(MaintenanceError(error.toString()));
            },
          );
    } catch (e) {
      emit(MaintenanceError(e.toString()));
    }
  }

  void search(String value) {
    searchText = value.trim().toLowerCase();

    applyFilter();

    emit(MaintenanceSuccess());
  }

  void applyFilter() {
    List<ProductModel> result = List.from(allProducts);

    if (searchText.isNotEmpty) {
      result = result.where((product) {
        return product.matchesMaintenanceQuery(searchText);
      }).toList();
    }

    result.sort((a, b) {
      final first = int.tryParse(a.productNumber) ?? 0;
      final second = int.tryParse(b.productNumber) ?? 0;

      return first.compareTo(second);
    });

    filteredProducts = result;
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
