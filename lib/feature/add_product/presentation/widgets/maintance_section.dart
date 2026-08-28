import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/feature/add_product/data/model/maintance_data.dart';
import 'package:a_p_r_c/feature/add_product/presentation/widgets/custom_product_text_form_field.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MaintenanceSection extends StatelessWidget {
  final List<MaintenanceData> maintenanceList;
  final VoidCallback onAddMaintenance;
  final Function(int index) onRemoveMaintenance;
  final Function(int index)? onSelectDate;
  final void Function(int)? onClearDate;

  const MaintenanceSection({
    super.key,
    required this.maintenanceList,
    required this.onAddMaintenance,
    required this.onRemoveMaintenance,
    this.onSelectDate, this.onClearDate,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return Container(
      padding: REdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.handyman_outlined,
                color: ColorManager.primaryColor,
                size: 24.sp,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  appLocalizations.maintenance,
                  style: GoogleFonts.inter(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: ColorManager.primaryColor,
                  ),
                ),
              ),
              InkWell(
                onTap: onAddMaintenance,
                borderRadius: BorderRadius.circular(20.r),
                child: Container(
                  padding: REdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: ColorManager.primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.add_rounded,
                    color: ColorManager.primaryColor,
                    size: 22.sp,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: maintenanceList.length,
            itemBuilder: (context, index) {
              final item = maintenanceList[index];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (index > 0) ...[
                    Padding(
                      padding: REdgeInsets.symmetric(vertical: 16),
                      child: Divider(
                        color: const Color(0xFFCBD5E1),
                        thickness: 1.w,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${appLocalizations.maintenance} #${index + 1}",
                          style: GoogleFonts.inter(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: ColorManager.primaryColor,
                          ),
                        ),
                        IconButton(
                          onPressed: () => onRemoveMaintenance(index),
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: ColorManager.error,
                            size: 20.sp,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                  ],

                  CustomProductTextFormField(
                    labelText: appLocalizations.supervisorName,
                    hintText: appLocalizations.enterSupervisorName,
                    controller: item.supervisorController,
                    multiLine: true,
                    isInstall: true,
                    prefixIcon: const Icon(
                      Icons.person_outline,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  CustomProductTextFormField(
                    labelText: appLocalizations.location,
                    hintText: appLocalizations.enterLocation,
                    controller: item.locationController,
                    isInstall: true,
                    multiLine: true,
                    prefixIcon: const Icon(
                      Icons.location_on_outlined,
                      color: Color(0xFF1E293B),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  CustomProductTextFormField(
                    labelText: appLocalizations.quantity,
                    hintText: "0",
                    isInstall: true,
                    controller: item.quantityController,
                    keyboardType: TextInputType.number,
                    prefixIcon: const Icon(
                      Icons.pin_outlined,
                      color: Color(0xFF1E293B),
                    ),
                  ),

                  SizedBox(height: 16.h),
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: item.dateController,
                    builder: (context, value, child) {
                      return CustomProductTextFormField(
                        labelText: appLocalizations.date,
                        hintText: "MM/DD/YYYY",
                        controller: item.dateController,
                        readOnly: true,
                        isInstall: true,
                        onTap: onSelectDate != null
                            ? () => onSelectDate!(index)
                            : null,
                        prefixIcon: Icon(
                          Icons.calendar_today_outlined,
                          color: const Color(0xFF64748B),
                          size: 20.sp,
                        ),
                        suffixIcon: value.text.isNotEmpty
                            ? IconButton(
                          onPressed: ()=> onClearDate?.call(index),
                          icon: Icon(
                            Icons.close,
                            color: ColorManager.red,
                          ),
                        )
                            : null,
                      );
                    },
                  ),

                  SizedBox(height: 16.h),

                  CustomProductTextFormField(
                    labelText: appLocalizations.notes,
                    hintText: appLocalizations.write_maintenance_notes,
                    controller: item.notesController,
                    isInstall: true,
                    multiLine: true,
                    prefixIcon: const Icon(
                      Icons.note_alt_outlined,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}