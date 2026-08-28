import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ProductInfoCard extends StatelessWidget {
  final ProductModel product;

  const ProductInfoCard({super.key, required this.product});

  Color _parseHexColor(String hexString) {
    if (hexString.isEmpty) return Colors.transparent;

    String cleanHex = hexString.replaceAll("#", "").trim();
    if (cleanHex.startsWith("0x") || cleanHex.startsWith("0X")) {
      cleanHex = cleanHex.substring(2);
    }
    if (cleanHex.length == 6) {
      cleanHex = "FF$cleanHex";
    }

    int? parsedInt = int.tryParse(cleanHex, radix: 16);
    return parsedInt != null ? Color(parsedInt) : Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final hexColor = _parseHexColor(product.color);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: ColorManager.greyDivider, width: 1),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.settings_suggest_outlined,
                color: ColorManager.primaryColor,
                size: 22.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                appLocalizations.technicalSpecs,
                style: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: ColorManager.primaryColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          _buildSpecRow(
            title: appLocalizations.category,
            value: product.category,
          ),
          _buildSpecRow(
            title: appLocalizations.qTY,
            value:
                "${product.availableQuantity} / ${product.quantity} ${appLocalizations.sparePartUnits}",
          ),
          if (product.material.isNotEmpty)
            _buildSpecRow(
              title: appLocalizations.material,
              value: product.material,
            ),
          if (product.color.isNotEmpty)
            _buildSpecRow(
              title: appLocalizations.color,
              value: product.color,
              colorCircle: hexColor,
            ),
          if (product.dimensions.isNotEmpty)
            _buildSpecRow(
              title: appLocalizations.size.toUpperCase(),
              value: product.dimensions,
            ),
          _buildSpecRow(
            title: appLocalizations.status,
            value:
                "${product.isInstalled ? appLocalizations.installed : appLocalizations.available} / ${product.hasMaintenance ? appLocalizations.maintenance : appLocalizations.newProduct}",
          ),
          _buildSpecRow(
            title: appLocalizations.installationCount,
            value: product.installations.length.toString(),
          ),
          _buildSpecRow(
            title: appLocalizations.maintenanceCount,
            value: product.maintenances.length.toString(),
          ),
          if (product.productDate != null)
            _buildSpecRow(
              title: appLocalizations.sparePartDate.toUpperCase(),
              value: _formatDate(product.productDate!, true),
            ),
          _buildSpecRow(
            title: appLocalizations.added.toUpperCase(),
            value: _formatDate(product.createdAt),
            showDivider: product.updatedAt != null ? true : false,
          ),
          if (product.updatedAt != null)
            _buildSpecRow(
              title: appLocalizations.modified.toUpperCase(),
              value: _formatDate(product.updatedAt!),
              showDivider: false,
            ),
        ],
      ),
    );
  }

  Widget _buildSpecRow({
    required String title,
    required String value,
    Color? colorCircle,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 5,
                child: Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    color: ColorManager.greyDark,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                flex: 8,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (colorCircle != null &&
                        colorCircle != Colors.transparent) ...[
                      Container(
                        width: 20.w,
                        height: 20.h,
                        decoration: BoxDecoration(
                          color: colorCircle,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.grey.shade400,
                            width: 1,
                          ),
                        ),
                      ),
                      SizedBox(width: 6.w),
                    ],
                    Flexible(
                      child: Text(
                        value,
                        textAlign: TextAlign.end,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: ColorManager.blackText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(
            color: ColorManager.greyDivider,
            height: 1,
            thickness: 1,
          ),
      ],
    );
  }

  String _formatDate(DateTime date, [bool isProductDate = false]) {
    return DateFormat(
      isProductDate ? "dd MMM yyyy" : "dd MMM yyyy • hh:mm a",
    ).format(date);
  }
}
