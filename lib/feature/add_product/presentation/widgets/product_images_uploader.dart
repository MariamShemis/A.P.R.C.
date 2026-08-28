import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';

class ProductImagesUploader extends StatelessWidget {
  final String? mainImagePath;
  final List<String> additionalImages;
  final VoidCallback onPickMainImage;
  final Function(int index) onPickAdditionalImage;
  final VoidCallback? onRemoveMainImage;
  final Function(int index)? onRemoveAdditionalImage;

  const ProductImagesUploader({
    super.key,
    this.mainImagePath,
    required this.additionalImages,
    required this.onPickMainImage,
    required this.onPickAdditionalImage,
    this.onRemoveMainImage,
    this.onRemoveAdditionalImage,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Container(
      padding: REdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.image_outlined,
                color: ColorManager.primaryColor,
                size: 22.sp,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  appLocalizations.sparePartImagery,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: ColorManager.primaryColor,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 18.h),

          GestureDetector(
            onTap: onPickMainImage,
            child: _buildMainImageUploadArea(context),
          ),

          SizedBox(height: 14.h),

          _buildAdditionalImagesArea(),
        ],
      ),
    );
  }

  Widget _buildMainImageUploadArea(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return DottedBorder(
      color: const Color(0xFFCBD5E1),
      strokeWidth: 1.5,
      dashPattern: const [6, 4],
      borderType: BorderType.RRect,
      radius: Radius.circular(16.r),
      child: Container(
        height: 220.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: (mainImagePath != null && mainImagePath!.isNotEmpty)
            ? Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: _buildImage(mainImagePath!),
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: onRemoveMainImage,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: ColorManager.error,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
          ],
        )
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              height: 56.w,
              decoration: BoxDecoration(
                color: ColorManager.primaryColor.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.add_a_photo_outlined,
                size: 26.sp,
                color: ColorManager.primaryColor,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              appLocalizations.noImageAvailable,
              style: GoogleFonts.inter(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: ColorManager.blackText,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              appLocalizations.tap_to_upload_image,
              style: GoogleFonts.inter(
                fontSize: 12.sp,
                color: ColorManager.greyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdditionalImagesArea() {
    return Row(
      children: List.generate(
        3,
            (index) {
          final hasImage = index < additionalImages.length;

          return Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: GestureDetector(
                onTap: () => onPickAdditionalImage(index),
                child: DottedBorder(
                  color: const Color(0xFFCBD5E1),
                  strokeWidth: 1.5,
                  dashPattern: const [5, 4],
                  borderType: BorderType.RRect,
                  radius: Radius.circular(12.r),
                  child: Container(
                    height: 80.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: hasImage
                        ? Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: SizedBox(
                            width: double.infinity,
                            height: double.infinity,
                            child: _buildImage(additionalImages[index]),
                          ),
                        ),
                        Positioned(
                          top: 4,
                          right: 4,
                          child: GestureDetector(
                            onTap: () => onRemoveAdditionalImage?.call(index),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: ColorManager.error,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 12,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                        : Center(
                      child: Icon(
                        Icons.add_photo_alternate_outlined,
                        size: 22.sp,
                        color: ColorManager.greyMedium,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildImage(String path) {
    if (path.startsWith("http")) {
      return Image.network(
        path,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, color: ColorManager.greyMedium),
      );
    }

    return Image.file(
      File(path),
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, color: ColorManager.greyMedium),
    );
  }
}