import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/feature/back_up/data/cubit/back_up_cubit.dart';
import 'package:a_p_r_c/feature/main_layout/home/presentation/view/home_tab.dart';
import 'package:a_p_r_c/feature/main_layout/installations/presentation/view/installation_tab.dart';
import 'package:a_p_r_c/feature/main_layout/maintenance/presentation/view/maintenance_tab.dart';
import 'package:a_p_r_c/feature/main_layout/products/presentation/view/products_tab.dart';
import 'package:a_p_r_c/feature/main_layout/profile/presentation/view/profile_tab.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> with WidgetsBindingObserver {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeTab(),
    ProductsTab(),
    InstallationTab(),
    MaintenanceTab(),
    ProfileTab(),
  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BackupCubit>().performAutoBackup(checkPeriodic: true);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      context.read<BackupCubit>().performAutoBackup(checkPeriodic: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            navigationBarTheme: NavigationBarThemeData(
              backgroundColor: const Color(0xFFEDEDF3),
              elevation: 10,
              indicatorColor: ColorManager.secondary,
              //const Color(0xFFFFC641),
              indicatorShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24.r),
              ),
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return GoogleFonts.inter(
                    color: ColorManager.primaryColor,
                    //const Color(0xFF4A3E10),
                    fontWeight: FontWeight.bold,
                    fontSize: 13.sp,
                  );
                }
                return GoogleFonts.inter(
                  color: ColorManager.greyDark,
                  fontWeight: FontWeight.w500,
                  fontSize: 12.sp,
                );
              }),
              iconTheme: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return IconThemeData(
                    color: ColorManager.primaryColor,
                    //const Color(0xFF4A3E10),
                    size: 26.r,
                  );
                }
                return IconThemeData(color: ColorManager.greyDark, size: 24.r);
              }),
            ),
          ),
          child: NavigationBar(
            height: 80.h,
            selectedIndex: _currentIndex,
            onDestinationSelected: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            destinations: [
              NavigationDestination(
                icon: Icon(
                  _currentIndex == 0 ? Icons.home_filled : Icons.home_outlined,
                ),
                label: appLocalizations.home,
              ),
              NavigationDestination(
                icon: Icon(
                  _currentIndex == 1
                      ? Icons.archive_rounded
                      : Icons.archive_outlined,
                ),
                label: appLocalizations.spareParts,
              ),
              NavigationDestination(
                icon: Icon(
                  _currentIndex == 2 ? Icons.build : Icons.build_outlined,
                ),
                label: appLocalizations.installed,
              ),
              NavigationDestination(
                icon: Icon(
                  _currentIndex == 3
                      ? Icons.home_repair_service
                      : Icons.home_repair_service_outlined,
                ),
                label: appLocalizations.maintenance,
              ),
              NavigationDestination(
                icon: Icon(
                  _currentIndex == 4 ? Icons.person : Icons.person_outline,
                ),
                label: appLocalizations.profile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
