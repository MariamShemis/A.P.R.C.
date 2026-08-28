import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/core/utils/validators/product_validators.dart';
import 'package:a_p_r_c/feature/add_product/presentation/widgets/custom_product_text_form_field.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class PhysicalAttributesSection extends StatelessWidget {
  final TextEditingController materialController;
  final TextEditingController primaryColorController;
  final TextEditingController sizeController;
  final TextEditingController quantityController;
  final TextEditingController dateController;
  final Widget? colorSuffixIcon;
  final VoidCallback? onColorTap;
  final VoidCallback? onDateTap;
  final void Function(String)? onChangedColor;
  final VoidCallback? onClearDate;
  final VoidCallback? onRemoveColor;

  const PhysicalAttributesSection({
    super.key,
    required this.materialController,
    required this.primaryColorController,
    required this.sizeController,
    required this.quantityController,
    required this.dateController,
    this.colorSuffixIcon,
    this.onChangedColor,
    this.onColorTap,
    this.onDateTap,
    this.onClearDate,
    this.onRemoveColor,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.inventory_2_outlined,
                color: ColorManager.primaryColor,
                size: 22.sp,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  appLocalizations.sparePartsDetails,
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
          SizedBox(height: 20.h),
          CustomProductTextFormField(
            labelText: appLocalizations.initialQuantity,
            hintText: appLocalizations.enter_quantity,
            controller: quantityController,
            keyboardType: TextInputType.number,
            validator: (value) =>
                ProductValidators.validateQuantity(value, context),
          ),
          SizedBox(height: 16.h),
          CustomProductTextFormField(
            labelText: appLocalizations.material,
            hintText: appLocalizations.enter_material,
            multiLine: true,
            controller: materialController,
            validator: (value) =>
                ProductValidators.validateMaterial(value, context),
            keyboardType: TextInputType.text,
          ),
          SizedBox(height: 16.h),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: primaryColorController,
            builder: (context, value, child) {
              return CustomProductTextFormField(
                readOnly: true,
                onTap: onColorTap,
                labelText: appLocalizations.primaryColor,
                hintText: appLocalizations.enter_color,
                controller: primaryColorController,
                onChanged: onChangedColor,
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (colorSuffixIcon != null) colorSuffixIcon!,
                    SizedBox(width: 0.w),
                    if (value.text.isNotEmpty)
                      IconButton(
                        onPressed: onRemoveColor,
                        icon: Icon(
                          Icons.close,
                          color: ColorManager.red,
                          size: 20.sp,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
          SizedBox(height: 16.h),
          CustomProductTextFormField(
            labelText:
                "${appLocalizations.size} / ${appLocalizations.dimensions}",
            hintText: appLocalizations.enter_size,
            controller: sizeController,
            multiLine: true,
            validator: (value) =>
                ProductValidators.validateSize(value, context),
            keyboardType: TextInputType.text,
          ),
          SizedBox(height: 16.h),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: dateController,
            builder: (context, value, child) {
              return CustomProductTextFormField(
                labelText: appLocalizations.date,
                hintText: "MM/DD/YYYY",
                controller: dateController,
                readOnly: true,
                onTap: onDateTap,
                prefixIcon: Icon(
                  Icons.calendar_today_outlined,
                  color: const Color(0xFF64748B),
                  size: 20.sp,
                ),
                suffixIcon: value.text.isNotEmpty
                    ? IconButton(
                        onPressed: onClearDate,
                        icon: Icon(Icons.close, color: ColorManager.red),
                      )
                    : null,
              );
            },
          ),
        ],
      ),
    );
  }
}
