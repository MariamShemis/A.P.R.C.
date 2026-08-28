import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:a_p_r_c/feature/product_material_list/data/model/product_material_model.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductMaterialListPreview extends StatelessWidget {
  final ProductModel product;

  const ProductMaterialListPreview({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;

    final materials = product.materialList;
    if (materials.isEmpty) {
      return const SizedBox();
    }

    final tableName = product.materialTableName ?? appLocalizations.mONEL;
    final columns = product.materialColumns ?? ["ABB", "Spriano", "Rose", "Yokogawa"];
    final totalCount = materials.fold(0, (sum, item) => sum + item.count);

    return Card(
      elevation: 5,
      color: ColorManager.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Column(
        children: [
          Container(
            padding: REdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
              color: ColorManager.secondary,
            ),
            child: Center(
              child: Text(
                tableName,
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: ColorManager.blackText,
                ),
              ),
            ),
          ),
          Padding(
            padding: REdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowHeight: 45.h,
                    columns: [
                      DataColumn(label: Text(appLocalizations.no_)),
                      DataColumn(label: Text(appLocalizations.tagName)),
                      ...columns.map((col) => DataColumn(label: Text(col))),
                      DataColumn(label: Text(appLocalizations.count)),
                      DataColumn(label: Text(appLocalizations.notes)),
                    ],
                    rows: materials.map((item) {
                      return DataRow(
                        cells: [
                          DataCell(Text(item.no.toString())),
                          DataCell(Text(item.tagName)),
                          ...columns.map((col) {
                            final val = item.brands[col] ?? 0;
                            return DataCell(Text(val.toString()));
                          }),

                          DataCell(Text(item.count.toString())),
                          DataCell(
                            SizedBox(
                              width: 200.w,
                              child: Text(
                                item.notes,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
                SizedBox(height: 15.h),
                Container(
                  width: double.infinity,
                  padding: REdgeInsets.symmetric(
                    vertical: 12.h,
                    horizontal: 15.w,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        appLocalizations.totalCount,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 15.w),
                      Container(
                        padding: REdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          totalCount.toString(),
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}