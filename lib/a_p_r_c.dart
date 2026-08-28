import 'package:a_p_r_c/core/routes/app_routes.dart';
import 'package:a_p_r_c/core/routes/routes_generator.dart';
import 'package:a_p_r_c/core/theme/theme_manager.dart';
import 'package:a_p_r_c/feature/language/data/cubit/language_cubit.dart';
import 'package:a_p_r_c/feature/language/data/cubit/language_state.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class APRC extends StatelessWidget {
  const APRC({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 882),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context, child) => BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, state) {
          return MaterialApp(
            title: "A.P.R.C",
            debugShowCheckedModeBanner: false,
            onGenerateRoute: RoutesGenerator.router,
            initialRoute: AppRoutes.splashScreen,
            theme: ThemeManager.light,
            themeMode: ThemeMode.light,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: state.locale,
          );
        },
      ),
    );
  }
}
