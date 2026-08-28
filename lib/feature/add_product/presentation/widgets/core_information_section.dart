import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/core/utils/validators/product_validators.dart';
import 'package:a_p_r_c/feature/add_product/presentation/widgets/custom_product_text_form_field.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';

class CoreInformationSection extends StatelessWidget {
  final TextEditingController productNumberController;
  final TextEditingController categoryController;
  final TextEditingController productNameController;
  final TextEditingController descriptionController;

  const CoreInformationSection({
    super.key,
    required this.productNumberController,
    required this.categoryController,
    required this.productNameController,
    required this.descriptionController,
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
                Icons.assignment_outlined,
                color: ColorManager.primaryColor,
                size: 22.sp,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  appLocalizations.basicInformation,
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
            labelText: "${appLocalizations.sparePartNumber} ",
            hintText: appLocalizations.enter_spare_part_number,
            keyboardType: TextInputType.number,
            controller: productNumberController,
            validator: (value) =>
                ProductValidators.validateProductNumber(value, context),
          ),
          SizedBox(height: 16.h),
          CustomProductTextFormField(
            labelText: "${appLocalizations.sparePartName} ",
            keyboardType: TextInputType.name,
            hintText: appLocalizations.enter_spare_part_name,
            multiLine: true,
            controller: productNameController,
            validator: (value) =>
                ProductValidators.validateProductName(value, context),
          ),
          SizedBox(height: 16.h),
          CustomProductTextFormField(
            labelText: "${appLocalizations.category} ",
            hintText: appLocalizations.enter_category,
            multiLine: true,
            keyboardType: TextInputType.text,
            controller: categoryController,
            validator: (value) =>
                ProductValidators.validateCategory(value, context),
          ),
          SizedBox(height: 16.h),
          CustomProductTextFormField(
            labelText: appLocalizations.description,
            multiLine: true,
            keyboardType: TextInputType.text,
            hintText: appLocalizations.enter_description,
            controller: descriptionController,
            validator: (value) =>
                ProductValidators.validateDescription(value, context),
          ),
        ],
      ),
    );
  }
}