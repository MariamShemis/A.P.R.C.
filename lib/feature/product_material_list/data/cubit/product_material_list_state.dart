part of 'product_material_list_cubit.dart';

abstract class ProductMaterialListState {}

final class ProductMaterialListInitial extends ProductMaterialListState {}

final class ProductMaterialListLoading extends ProductMaterialListState {}

final class ProductMaterialListSuccess extends ProductMaterialListState {}

final class ProductMaterialListError extends ProductMaterialListState {
  final String message;

  ProductMaterialListError(this.message);
}
