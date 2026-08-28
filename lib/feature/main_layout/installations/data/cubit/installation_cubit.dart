import 'dart:async';

import 'package:a_p_r_c/core/services/firebase_auth_services.dart';
import 'package:a_p_r_c/core/services/products_firebase_service.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'installation_state.dart';

class InstallationCubit extends Cubit<InstallationState> {
  InstallationCubit() : super(InstallationInitial());

  static InstallationCubit get(context) => BlocProvider.of(context);

  List<ProductModel> allProducts = [];
  List<ProductModel> filteredProducts = [];
  String searchText = "";
  StreamSubscription<List<ProductModel>>? _subscription;

  Future<void> loadInstallations() async {
    emit(InstallationLoading());

    try {
      final uid = FirebaseAuthServices.currentUserId()!;

      await _subscription?.cancel();

      _subscription = ProductsFirebaseServices.installedProductsStream(uid)
          .listen((products) {
            allProducts = products;
            applyFilter();
            emit(InstallationSuccess());
          });
    } catch (e) {
      emit(InstallationError(e.toString()));
    }
  }

  void search(String value) {
    searchText = value.toLowerCase();
    applyFilter();
    emit(InstallationSuccess());
  }

  void applyFilter() {
    List<ProductModel> result = List.from(allProducts);

    if (searchText.isNotEmpty) {
      result = result.where((product) {
        return product.matchesInstallationQuery(searchText);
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
