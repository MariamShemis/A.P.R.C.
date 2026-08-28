import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:flutter/material.dart';

class FixedRightScrollbar extends StatelessWidget {
  final ScrollController controller;
  final Widget child;

  const FixedRightScrollbar({
    super.key,
    required this.controller,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: RawScrollbar(
        controller: controller,
        thumbVisibility: true,
        trackVisibility: true,
        thickness: 6,
        radius: const Radius.circular(10),
        thumbColor: ColorManager.greyDark.withOpacity(0.6),
        child: Directionality(
          textDirection: Directionality.of(context),
          child: child,
        ),
      ),
    );
  }
}