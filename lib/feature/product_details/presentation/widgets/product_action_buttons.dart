import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductActionButtons extends StatelessWidget {
  final VoidCallback onMaterialList;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ProductActionButtons({
    super.key,
    required this.onEdit,
    required this.onDelete,
    required this.onMaterialList,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: onMaterialList,
            child: Text(appLocalizations.addSparePartDetails),
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                child: OutlinedButton(
                  onPressed: onEdit,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: ColorManager.blackText,
                      width: 1,
                    ),
                    foregroundColor: ColorManager.blackText,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40.r),
                    ),
                  ),
                  child: Text(appLocalizations.edit.toUpperCase()),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: SizedBox(
                child: OutlinedButton(
                  onPressed: onDelete,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: ColorManager.red, width: 1),
                    foregroundColor: ColorManager.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40.r),
                    ),
                  ),
                  child: Text(appLocalizations.delete.toUpperCase()),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
