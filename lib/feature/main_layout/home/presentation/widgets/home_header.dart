import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.name,
    required this.image,
  });

  final String name;
  final Widget image;

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Container(
          padding: REdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: ColorManager.yellow,
              width: 1.5,
            ),
          ),
          child: image,
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${appLocalizations.welcome_back} ✨", style: textTheme.bodySmall),
              SizedBox(height: 4.h),
              Text(name, style: textTheme.titleMedium),
            ],
          ),
        ),
      ],
    );
  }
}
