import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;

  const ProductCard({super.key, required this.product, required this.onTap});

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

    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 20.h),
        decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24.r),
                  ),
                  child: product.mainImage.isEmpty
                      ? Container(
                    height: 220.h,
                    width: double.infinity,
                    color: ColorManager.secondary.withOpacity(0.5),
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
                Padding(
                  padding: EdgeInsets.all(18.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              product.productName,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.bold,
                                color: ColorManager.blackText,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: ColorManager.grey,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Text(
                              "${appLocalizations.iD}: ${product.productNumber}",
                              style: GoogleFonts.inter(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: ColorManager.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (product.description.isNotEmpty) ...[
                        SizedBox(height: 8.h),
                        Text(
                          product.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.manrope(
                            color: ColorManager.greyDark,
                            fontWeight: FontWeight.w400,
                            fontSize: 16.sp,
                          ),
                        ),
                      ],
                      Divider(height: 32.h, color: ColorManager.grey),
                      Row(
                        children: [
                          Expanded(
                            child: _buildQuantity(
                              appLocalizations.qTY,
                              product.quantity.toString().padLeft(2, '0'),
                            ),
                          ),
                          Expanded(
                            child: _buildQuantity(
                              appLocalizations.availableQuantity,
                              product.availableQuantity.toString().padLeft(
                                2,
                                '0',
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      Row(
                        children: [
                          if (product.category.isNotEmpty)
                            Expanded(
                              child: Row(
                                children: [
                                  Text(
                                    "${appLocalizations.category.toUpperCase()}: ",
                                    style: GoogleFonts.manrope(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w600,
                                      color: ColorManager.greyDark,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  SizedBox(width: 4.w),
                                  Flexible(
                                    child: Text(
                                      product.category,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: GoogleFonts.manrope(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w700,
                                        color: ColorManager.blackText,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (product.category.isNotEmpty && product.productDate != null)
                            SizedBox(width: 8.w),
                          if (product.productDate != null)
                            Expanded(
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today,
                                    color: ColorManager.primaryColor,
                                    size: 18.sp,
                                  ),
                                  SizedBox(width: 6.w),
                                  Flexible(
                                    child: Text(
                                      "${product.productDate?.day}/${product.productDate?.month}/${product.productDate?.year}",
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: GoogleFonts.manrope(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w700,
                                        color: ColorManager.blackText,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              top: 16.h,
              left: 14.w,
              child: Row(
                children: [
                  _buildStatusBadge(installationText, installationColor),
                  SizedBox(width: 8.w),
                  _buildStatusBadge(maintenanceText, maintenanceColor),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 13.sp,
        ),
      ),
    );
  }

  Widget _buildQuantity(String quantityText, String value) {
    return RichText(
      text: TextSpan(
        style: GoogleFonts.manrope(
          fontSize: 12.sp,
          color: ColorManager.greyDark,
          fontWeight: FontWeight.w600,
        ),
        children: [
          TextSpan(text: "$quantityText: "),
          TextSpan(
            text: value,
            style: GoogleFonts.manrope(
              fontSize: 15.sp,
              color: ColorManager.success,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}