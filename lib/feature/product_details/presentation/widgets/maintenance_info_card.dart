import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/maintance_model.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class MaintenanceInfoCard extends StatelessWidget {
  final MaintenanceModel maintenance;
  final int maintenanceNumber;

  const MaintenanceInfoCard({
    super.key,
    required this.maintenance,
    required this.maintenanceNumber,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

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
                Icons.handyman_outlined,
                color: ColorManager.primaryColor,
                size: 20.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                "${appLocalizations.maintenance} #$maintenanceNumber",
                style: GoogleFonts.playfairDisplay(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: ColorManager.primaryColor,
                ),
              ),
            ],
          ),

          Divider(height: 24.h, color: ColorManager.grey),

          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  appLocalizations.supervisor,
                  maintenance.supervisor,
                ),
              ),
              Expanded(
                child: _buildInfoItem(
                  appLocalizations.quantity,
                  maintenance.quantity.toString(),
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),
          Row(
            children: [
              if (maintenance.location.isNotEmpty)
                Expanded(child: _buildInfoItem(appLocalizations.location, maintenance.location)),

              SizedBox(width: 12.h),

              if (maintenance.maintenanceDate != null)
                Expanded(
                  child: _buildInfoItem(
                    appLocalizations.date,
                    DateFormat("dd/MM/yyyy").format(maintenance.maintenanceDate!),
                  ),
                ),
            ],
          ),

          if (maintenance.notes.isNotEmpty) ...[
            SizedBox(height: 12.h),
            _buildInfoItem(appLocalizations.notes, maintenance.notes),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 11.sp,
            color: ColorManager.grey2,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 14.sp,
            color: ColorManager.blackText,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
