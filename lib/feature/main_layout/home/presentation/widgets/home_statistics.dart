import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/feature/main_layout/home/data/model/dashboard_model.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeStatistics extends StatelessWidget {
  const HomeStatistics({super.key, required this.dashboard});

  final DashboardModel dashboard;

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;

    final size = MediaQuery.sizeOf(context);
    final double cardAspectRatio = size.height < 650 ? 1.1 : 1.31;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12.w,
      mainAxisSpacing: 12.h,
      childAspectRatio: cardAspectRatio,
      children: [
        _StatisticCard(
          title: appLocalizations.spareParts,
          productsCount: dashboard.totalProducts,
          itemsCount: dashboard.totalItems,
          icon: Icons.inventory_2_outlined,
        ),
        _StatisticCard(
          title: appLocalizations.available,
          productsCount: dashboard.availableProducts,
          itemsCount: dashboard.availableItems,
          icon: Icons.check_circle_outline,
        ),

        _StatisticCard(
          title: appLocalizations.installation,
          productsCount: dashboard.installedProducts,
          itemsCount: dashboard.installedItems,
          icon: Icons.build_outlined,
        ),

        _StatisticCard(
          title: appLocalizations.used,
          productsCount: dashboard.maintenanceProducts,
          itemsCount: dashboard.maintenanceItems,
          icon: Icons.home_repair_service_outlined,
        ),
        _StatisticCard(
          title: appLocalizations.newProduct,
          productsCount: dashboard.newProducts,
          itemsCount: dashboard.newItems,
          icon: Icons.fiber_new,
        ),
      ],
    );
  }
}

class _StatisticCard extends StatelessWidget {
  const _StatisticCard({
    super.key,
    required this.title,
    required this.productsCount,
    required this.itemsCount,
    required this.icon,
    this.isHighlighted = false,
  });

  final String title;
  final int productsCount;
  final int itemsCount;
  final IconData icon;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final appLocalizations = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: isHighlighted ? const Color(0xffFCFAF4) : ColorManager.white,
        borderRadius: BorderRadius.circular(20.r),
        border: isHighlighted
            ? Border.all(color: ColorManager.primaryColor.withOpacity(.2))
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: REdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.r),
                  color: ColorManager.secondary.withOpacity(.5),
                ),
                child: Icon(
                  icon,
                  color: ColorManager.primaryColor,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.h),
              Expanded(
                child: Text(
                  title.toUpperCase(),
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
          const Spacer(),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              children: [
                Text(
                  "$productsCount",
                  style: GoogleFonts.inter(
                    fontSize: 15.sp,
                    color: ColorManager.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 6.w),
                Text(
                  appLocalizations.spareParts,
                  style: textTheme.bodySmall!.copyWith(fontSize: 11.sp),
                ),
              ],
            ),
          ),
          SizedBox(height: 6.h),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              children: [
                Text(
                  "$itemsCount",
                  style: GoogleFonts.inter(
                    fontSize: 15.sp,
                    color: ColorManager.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 6.w),
                Text(
                  appLocalizations.sparePartUnits,
                  style: textTheme.bodySmall!.copyWith(fontSize: 11.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
