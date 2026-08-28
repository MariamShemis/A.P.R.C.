import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MaintenanceProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onTap;

  const MaintenanceProductCard({super.key, required this.product, this.onTap});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    if (product.maintenances.isEmpty) {
      return const SizedBox.shrink();
    }
    final maintenance = product.maintenances.last;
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
      borderRadius: BorderRadius.circular(26.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 20.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24.r),
                  ),
                  child: product.mainImage.isEmpty
                      ? Container(
                          height: 220.h,
                          width: double.infinity,
                          color: ColorManager.secondary.withOpacity(0.2),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 72.w,
                                height: 72.w,
                                decoration: BoxDecoration(
                                  color: ColorManager.brownDark.withOpacity(
                                    .12,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.handyman_outlined,
                                  size: 36.sp,
                                  color: ColorManager.brownDark,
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
                                    color: ColorManager.secondary.withOpacity(
                                      .5,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.image_not_supported_outlined,
                                    size: 36.sp,
                                    color: ColorManager.brownDark,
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
                  SizedBox(height: 18.h),
                  Row(
                    children: [
                      Expanded(
                        child: _infoItem(
                          Icons.person_outline,
                          maintenance.supervisor,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      if (maintenance.location.isNotEmpty)
                        Expanded(
                          child: _infoItem(
                            Icons.location_on_outlined,
                            maintenance.location,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      Expanded(
                        child: _infoItem(
                          Icons.handyman_outlined,
                          "${maintenance.quantity} ${appLocalizations.units}",
                        ),
                      ),
                      SizedBox(width: 10.w),
                      if (maintenance.maintenanceDate != null)
                        Expanded(
                          child: _infoItem(
                            Icons.calendar_today_outlined,
                            "${maintenance.maintenanceDate?.day}/${maintenance.maintenanceDate?.month}/${maintenance.maintenanceDate?.year}",
                          ),
                        ),
                    ],
                  ),
                  Divider(height: 32.h, color: ColorManager.grey),
                  Row(
                    children: [
                      if (product.category.isNotEmpty)
                        Expanded(
                          child: Row(
                            children: [
                              Text(
                                "${appLocalizations.category}: ",
                                style: GoogleFonts.manrope(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                  color: ColorManager.greyDark,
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
                      if (product.category.isNotEmpty) SizedBox(width: 8.w),
                      Expanded(
                        child: _stat(
                          appLocalizations.maintenanceCount,
                          product.maintenances.length.toString(),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Expanded(
                        child: _stat(
                          appLocalizations.qTY,
                          product.quantity.toString(),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: _stat(
                          appLocalizations.maintenanceQuantity,
                          product.maintenanceQuantity.toString(),
                        ),
                      ),
                    ],
                  ),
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

  Widget _infoItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: ColorManager.primaryColor, size: 20.sp),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.manrope(
              fontWeight: FontWeight.w600,
              color: ColorManager.blackText,
              fontSize: 14.sp,
            ),
          ),
        ),
      ],
    );
  }

  Widget _stat(String title, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            "$title: ",
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: GoogleFonts.manrope(
              color: ColorManager.greyDark,
              fontSize: 12.sp,
            ),
          ),
        ),
        SizedBox(width: 4.w),
        Text(
          value,
          style: GoogleFonts.manrope(
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
            color: ColorManager.success,
          ),
        ),
      ],
    );
  }
}
