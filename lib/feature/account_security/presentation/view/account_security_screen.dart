import 'package:a_p_r_c/core/routes/app_routes.dart';
import 'package:a_p_r_c/core/utils/ui_utils.dart';
import 'package:a_p_r_c/feature/account_security/data/cubit/account_security_cubit.dart';
import 'package:a_p_r_c/feature/account_security/data/cubit/account_security_state.dart';
import 'package:a_p_r_c/feature/account_security/presentation/widgets/account_info_card.dart';
import 'package:a_p_r_c/feature/account_security/presentation/widgets/change_password_bottom_sheet.dart';
import 'package:a_p_r_c/feature/account_security/presentation/widgets/delete_account_dialog.dart';
import 'package:a_p_r_c/feature/account_security/presentation/widgets/security_switch_tile.dart';
import 'package:a_p_r_c/feature/account_security/presentation/widgets/security_tile.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/services/biometric_service.dart';

class AccountSecurityScreen extends StatefulWidget {
  const AccountSecurityScreen({super.key});

  @override
  State<AccountSecurityScreen> createState() => _AccountSecurityScreenState();
}

class _AccountSecurityScreenState extends State<AccountSecurityScreen> {
  bool biometricEnabled = false;

  // @override
  // void initState() {
  //   super.initState();
  //
  //   context.read<AccountSecurityCubit>().reloadUser();
  //   loadBiometric();
  // }
  @override
  void initState() {
    super.initState();
    final cubit = context.read<AccountSecurityCubit>();
    cubit.reloadUser();
    cubit.loadBiometricStatus();
  }

  Future<void> loadBiometric() async {
    final value = await context
        .read<AccountSecurityCubit>()
        .isBiometricEnabled();

    if (mounted) {
      setState(() {
        biometricEnabled = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final cubit = context.read<AccountSecurityCubit>();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text(appLocalizations.account_Security),
      ),
      body: BlocConsumer<AccountSecurityCubit, AccountSecurityState>(
        listener: (context, state) {
          if (state is ChangePasswordLoading) {
            UiUtils.showLoading(context, isDismissible: false);
          }
          if (state is DeleteAccountLoading) {
            UiUtils.showLoading(context, isDismissible: false);
          }

          if (state is ChangePasswordSuccess) {
            UiUtils.hideLoading(context);
            Navigator.pop(context);
            UiUtils.showToast(appLocalizations.password_changed_successfully);
          }

          if (state is ChangePasswordError) {
            UiUtils.hideLoading(context);
            UiUtils.showError(context, state.message);
          }

          if (state is DeleteAccountSuccess) {
            UiUtils.hideLoading(context);
            Navigator.pop(context);
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.login,
              (_) => false,
            );
            UiUtils.showToast(appLocalizations.account_deleted_successfully);
          }
          if (state is DeleteAccountError) {
            UiUtils.hideLoading(context);
            UiUtils.showError(context, state.message);
          }
          if (state is SendVerificationLoading) {
            UiUtils.showLoading(context, isDismissible: false);
          }

          if (state is SendVerificationSuccess) {
            UiUtils.hideLoading(context);
            UiUtils.showToast(
              "${appLocalizations.account_verified_successfully_with_Google} !",
            );
          }

          if (state is SendVerificationError) {
            UiUtils.hideLoading(context);
            UiUtils.showError(context, state.message);
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                AccountInfoCard(
                  email: cubit.email,
                  isVerified: cubit.isEmailVerified,
                ),
                SizedBox(height: 24.h),
                SecuritySwitchTile(
                  icon: Icons.fingerprint,
                  title: appLocalizations.fingerprintLogin,
                  subtitle: appLocalizations.secure_access_with_your_fingerprint,
                  value: cubit.isBiometricActive,
                  onChanged: (newValue) async {
                    if (newValue) {
                      final success = await BiometricService().authenticate();
                      if (success) {
                        await cubit.enableBiometric();
                      } else {
                        cubit.loadBiometricStatus();
                      }
                    } else {
                      await cubit.disableBiometric();
                    }
                  },
                ),
                SizedBox(height: 24.h),
                if (!cubit.isEmailVerified && cubit.isEmailAccount) ...[
                  SecurityTile(
                    icon: Icons.g_mobiledata_rounded,
                    title: "Verify with Google",
                    subtitle:
                        "Link your Google account to verify this email immediately",
                    onTap: () {
                      cubit.linkGoogleForVerification();
                    },
                  ),
                  SizedBox(height: 24.h),
                ],
                if (cubit.isEmailAccount)
                  SecurityTile(
                    icon: Icons.lock_outline_rounded,
                    title: appLocalizations.changePassword,
                    subtitle: appLocalizations.update_your_account_password,
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) => BlocProvider.value(
                          value: cubit,
                          child: const ChangePasswordBottomSheet(),
                        ),
                      );
                    },
                  ),

                if (cubit.isEmailAccount) SizedBox(height: 16.h),

                SecurityTile(
                  icon: Icons.delete_outline_rounded,
                  title: appLocalizations.deleteAccount,
                  subtitle: appLocalizations.permanently_delete_your_account,
                  color: Colors.red,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => BlocProvider.value(
                        value: cubit,
                        child: const DeleteAccountDialog(),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
