import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/core/widgets/app_search_field.dart';
import 'package:a_p_r_c/feature/main_layout/maintenance/data/cubit/maintenance_cubit.dart';
import 'package:a_p_r_c/feature/main_layout/maintenance/data/cubit/maintenance_state.dart';
import 'package:a_p_r_c/feature/main_layout/maintenance/presentation/widgets/maintenance_product_card.dart';
import 'package:a_p_r_c/feature/main_layout/products/presentation/widgets/fixed_right_scroll_bar.dart';
import 'package:a_p_r_c/feature/product_details/presentation/view/product_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../l10n/app_localizations.dart';

class MaintenanceTab extends StatefulWidget {
  const MaintenanceTab({super.key});

  @override
  State<MaintenanceTab> createState() => _MaintenanceTabState();
}

class _MaintenanceTabState extends State<MaintenanceTab> {
  final TextEditingController searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      MaintenanceCubit.get(context).loadMaintenance();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final cubit = MaintenanceCubit.get(context);

    return BlocBuilder<MaintenanceCubit, MaintenanceState>(
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: REdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    appLocalizations.maintenanceSpareParts,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 26.sp,
                      color: ColorManager.blackText,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  AppSearchField(
                    controller: searchController,
                    hintText:
                    "${appLocalizations.search_by_ID_Name_Category_Supervisor_or_Location}...",
                    onChanged: cubit.search,
                  ),
                  SizedBox(height: 12.h),
                  if (state is MaintenanceLoading)
                    const Expanded(
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (state is MaintenanceError)
                    Expanded(
                      child: Center(
                        child: Text(
                          "${appLocalizations.error}: ${state.message}",
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  else if (cubit.filteredProducts.isEmpty)
                      Expanded(
                        child: Center(
                          child: Text(
                            searchController.text.isEmpty
                                ? appLocalizations.noMaintenanceSpareParts
                                : appLocalizations.no_matching_spare_parts_found,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.manrope(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: ColorManager.greyDark,
                            ),
                          ),
                        ),
                      )
                    else
                      Expanded(
                        child: FixedRightScrollbar(
                          controller: _scrollController,
                          child: ListView.separated(
                            controller: _scrollController,
                            physics: const AlwaysScrollableScrollPhysics(
                              parent: BouncingScrollPhysics(),
                            ),
                            padding: REdgeInsets.only(right: 12, top: 4, bottom: 20),
                            itemCount: cubit.filteredProducts.length,
                            separatorBuilder: (_, __) => SizedBox(height: 14.h),
                            itemBuilder: (context, index) {
                              final product = cubit.filteredProducts[index];
                              return MaintenanceProductCard(
                                product: product,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ProductDetails(product: product),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}