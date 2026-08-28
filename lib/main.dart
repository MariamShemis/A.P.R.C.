import 'package:a_p_r_c/a_p_r_c.dart';
import 'package:a_p_r_c/feature/back_up/data/cubit/back_up_cubit.dart';
import 'package:a_p_r_c/feature/main_layout/installations/data/cubit/installation_cubit.dart';
import 'package:a_p_r_c/feature/main_layout/maintenance/data/cubit/maintenance_cubit.dart';
import 'package:a_p_r_c/feature/product_material_list/data/cubit/product_material_list_cubit.dart';
import 'package:a_p_r_c/firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a_p_r_c/feature/account_security/data/cubit/account_security_cubit.dart';
import 'package:a_p_r_c/feature/add_product/data/cubit/add_product_cubit.dart';
import 'package:a_p_r_c/feature/auth/data/cubit/auth_cubit.dart';
import 'package:a_p_r_c/feature/edit_profile/data/cubit/edit_profile_cubit.dart';
import 'package:a_p_r_c/feature/main_layout/home/data/cubit/home_cubit.dart';
import 'package:a_p_r_c/feature/main_layout/profile/data/cubit/profile_cubit.dart';
import 'package:a_p_r_c/feature/product_details/data/cubit/product_details_cubit.dart';
import 'feature/language/data/cubit/language_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => AuthCubit()),
      BlocProvider(create: (_) => HomeCubit()),
      BlocProvider(create: (_) => InstallationCubit()),
      BlocProvider(create: (_) => MaintenanceCubit()),
      BlocProvider(create: (_) => BackupCubit()),
      BlocProvider(create: (_) => ProductMaterialListCubit()),
      BlocProvider(create: (_) => LanguageCubit()..loadLanguage()),
      BlocProvider(create: (_) => AddProductCubit()),
      BlocProvider(create: (_) => ProductDetailsCubit()),
      BlocProvider(create: (_) => AccountSecurityCubit()),
      BlocProvider(create: (_) => EditProfileCubit()..loadProfile()),
      BlocProvider(create: (_) => ProfileCubit()),
    ],
    child: APRC(),
  ));
}
