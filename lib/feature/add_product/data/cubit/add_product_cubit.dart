import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a_p_r_c/core/services/cloudinary_services.dart';
import 'package:a_p_r_c/core/services/firebase_auth_services.dart';
import 'package:a_p_r_c/core/services/products_firebase_service.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';

import 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit() : super(AddProductInitialState());

  static AddProductCubit get(context) => BlocProvider.of(context);

  Future<void> addProduct({
    required ProductModel product,
    File? mainImage,
    required List<File> images,
  }) async {
    emit(AddProductLoadingState());

    try {
      final uid = FirebaseAuthServices.currentUserId();

      if (uid == null) {
        throw Exception("User not found");
      }

      // if (mainImage != null) {
      //   product.mainImage = await CloudinaryServices.uploadImage(mainImage);
      // }
      final futures = await Future.wait([
        if (mainImage != null)
          CloudinaryServices.uploadImage(mainImage),

        CloudinaryServices.uploadImages(images),
      ]);
      if (mainImage != null) {
        product.mainImage = futures[0] as String;
        product.images = futures[1] as List<String>;
      } else {
        product.images = futures[0] as List<String>;
      }

      // if (images.isNotEmpty) {
      //   product.images = await CloudinaryServices.uploadImages(images);
      // } else {
      //   product.images = [];
      // }

      await ProductsFirebaseServices.addProduct(uid: uid, product: product);

      emit(AddProductSuccessState());
    } catch (e) {
      emit(AddProductErrorState(e.toString()));
    }
  }

  Future<void> updateProduct({
    required ProductModel product,
    File? mainImage,
    List<File>? images,
    List<String>? oldImages,
    bool removeMainImage = false,
  }) async {
    emit(AddProductLoadingState());

    try {
      if (removeMainImage) {
        product.mainImage = '';
      } else if (mainImage != null) {
        product.mainImage = await CloudinaryServices.uploadImage(mainImage);
      }
      final uploadedImages = <String>[];
      if (images != null && images.isNotEmpty) {
        uploadedImages.addAll(await CloudinaryServices.uploadImages(images));
      }
      product.updatedAt = DateTime.now();

      product.images = [...?oldImages, ...uploadedImages];

      await ProductsFirebaseServices.updateProduct(
        uid: FirebaseAuthServices.currentUserId()!,
        product: product,
      );

      emit(AddProductSuccessState());
    } catch (e) {
      emit(AddProductErrorState(e.toString()));
    }
  }
}
