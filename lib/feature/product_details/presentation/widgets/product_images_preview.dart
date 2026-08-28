import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:a_p_r_c/feature/product_details/presentation/widgets/product_gallery_viewer.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductImagesPreview extends StatelessWidget {
  final ProductModel product;

  const ProductImagesPreview({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final installationText = product.isInstalled
        ? appLocalizations.installation
        : appLocalizations.available;

    final installationColor = product.isInstalled
        ? ColorManager.primaryColor
        : ColorManager.success;

    final maintenanceText = product.hasMaintenance
        ? appLocalizations.maintenance
        : appLocalizations.newProduct;

    final maintenanceColor = product.hasMaintenance
        ? ColorManager.darkBronze
        : ColorManager.yellow;
    final List<String> allImages = [
      if (product.mainImage.isNotEmpty) product.mainImage,
      ...product.images,
    ];
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: ColorManager.grey.withOpacity(0.5),
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Stack(
            children: [
              GestureDetector(
                onTap: () => _openGallery(context, allImages, 0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24.r),
                  child: product.mainImage.isEmpty
                      ? Container(
                          height: 220.h,
                          width: double.infinity,
                          color: ColorManager.secondary.withOpacity(0.5),
                          //Color(0xffD0C5AF).withOpacity(0.5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 72.w,
                                height: 72.w,
                                decoration: BoxDecoration(
                                  color: ColorManager.darkBronze.withOpacity(
                                    .12,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.inventory_2_outlined,
                                  size: 36.sp,
                                  color: ColorManager.darkBronze,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                appLocalizations.noImageAvailable,
                                style: GoogleFonts.manrope(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                  color: ColorManager.greyDark,
                                ),
                              ),
                            ],
                          ),
                        )
                      : CachedNetworkImage(
                          imageUrl: product.mainImage,
                          fadeInDuration: Duration.zero,
                          fadeOutDuration: Duration.zero,
                          height: 220.h,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(
                            height: 220.h,
                            color: Colors.grey.shade100,
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                          errorWidget: (_, __, ___) => Container(
                            height: 220.h,
                            width: double.infinity,
                            color: const Color(0xffF8F7F4),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 72.w,
                                  height: 72.w,
                                  decoration: BoxDecoration(
                                    color: ColorManager.darkBronze.withOpacity(
                                      .12,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.image_not_supported_outlined,
                                    size: 36.sp,
                                    color: ColorManager.darkBronze,
                                  ),
                                ),
                                SizedBox(height: 16.h),
                                Text(
                                  appLocalizations.noImageAvailable,
                                  style: GoogleFonts.manrope(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorManager.greyDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
              ),
              Positioned(
                top: 16.h,
                left: 16.w,
                child: Row(
                  children: [
                    _buildBadge(installationText, installationColor),
                    SizedBox(width: 8.w),
                    _buildBadge(maintenanceText, maintenanceColor),
                  ],
                ),
              ),
            ],
          ),
          if (product.images.isNotEmpty) ...[
            SizedBox(height: 12.h),
            Row(
              children: List.generate(product.images.length, (index) {
                final galleryIndex = product.mainImage.isNotEmpty
                    ? index + 1
                    : index;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: GestureDetector(
                      onTap: () =>
                          _openGallery(context, allImages, galleryIndex),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: CachedNetworkImage(
                          imageUrl: product.images[index],
                          height: 100.h,
                          fit: BoxFit.cover,
                          fadeInDuration: Duration.zero,
                          fadeOutDuration: Duration.zero,
                          placeholder: (_, __) =>
                              Container(color: Colors.grey.shade100),
                          errorWidget: (_, __, ___) => Container(
                            color: Colors.grey.shade200,
                            child: const Icon(Icons.broken_image),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Text(
        text,
        style: GoogleFonts.manrope(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 13.sp,
        ),
      ),
    );
  }

  void _openGallery(
    BuildContext context,
    List<String> allImages,
    int initialIndex,
  ) {
    if (allImages.isEmpty) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ProductGalleryViewer(images: allImages, initialIndex: initialIndex),
      ),
    );
  }
}
