import 'package:a_p_r_c/core/services/firebase_auth_services.dart';
import 'package:a_p_r_c/core/services/products_firebase_service.dart';
import 'package:a_p_r_c/feature/product_material_list/data/model/product_material_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_material_list_state.dart';

class ProductMaterialListCubit extends Cubit<ProductMaterialListState> {
  ProductMaterialListCubit() : super(ProductMaterialListInitial());

  static ProductMaterialListCubit get(BuildContext context) {
    return BlocProvider.of<ProductMaterialListCubit>(context);
  }

  Future<void> updateMaterialList({
    required String productId,
    required String tableName,
    required List<String> columns,
    required List<ProductMaterialModel> list,
  }) async {
    emit(ProductMaterialListLoading());

    try {
      await ProductsFirebaseServices.updateMaterialList(
        uid: FirebaseAuthServices.currentUserId()!,
        productId: productId,
        tableName: tableName,
        columns: columns,
        list: list,
      );

      emit(ProductMaterialListSuccess());
    } catch (e) {
      emit(ProductMaterialListError(e.toString()));
    }
  }
}
