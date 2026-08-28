import 'dart:io';

import 'package:dio/dio.dart';

class CloudinaryServices {
  CloudinaryServices._();

  static const String cloudName = "xpyxmz27";

  static const String uploadPreset = "a_p_r_c";

  static Future<String> uploadImage(File image) async {
    final dio = Dio();

    final formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(image.path),
      "upload_preset": uploadPreset,
      "folder": "a_p_r_c/products",
    });

    final response = await dio.post(
      "https://api.cloudinary.com/v1_1/$cloudName/image/upload",
      data: formData,
    );

    return response.data["secure_url"] as String;
  }
  // static Future<String> uploadImage(File image) async {
  //   final dio = Dio();
  //
  //   final compressed =
  //   await ImageCompressService.compress(image);
  //
  //   final formData = FormData.fromMap({
  //     "file": await MultipartFile.fromFile(compressed.path),
  //     "upload_preset": uploadPreset,
  //     "folder": "a_p_r_c/products",
  //   });
  //
  //   final response = await dio.post(
  //     "https://api.cloudinary.com/v1_1/$cloudName/image/upload",
  //     data: formData,
  //   );
  //
  //   return response.data["secure_url"];
  // }

  // static Future<List<String>> uploadImages(List<File> images) async {
  //   final List<String> urls = [];
  //
  //   for (final image in images) {
  //     urls.add(await uploadImage(image));
  //   }
  //
  //   return urls;
  // }
  static Future<List<String>> uploadImages(List<File> images) async {
    return await Future.wait(
      images.map((image) => uploadImage(image)),
    );
  }
}